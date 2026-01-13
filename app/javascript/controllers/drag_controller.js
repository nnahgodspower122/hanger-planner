import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    positionId: Number,
    updateUrl: String,
    viewerMode: Boolean
  }

  static targets = ["element"]

  connect() {
    if (this.viewerModeValue) {
      return
    }
    
    this.element.setAttribute("cursor", "move")
    this.element.style.cursor = "move"

    this.startX = null
    this.startY = null
    this.initialX = null
    this.initialY = null
    this.isDragging = false
  }

  highlight() {
    if (this.viewerModeValue || this.isDragging) return
    
    const aircraftBody = this.element.querySelector('.aircraft-body')
    if (aircraftBody) {
      aircraftBody.setAttribute('fill', '#60a5fa')
      aircraftBody.setAttribute('stroke', '#2563eb')
      aircraftBody.setAttribute('stroke-width', '0.35')
    }
    this.element.setAttribute('opacity', '0.9')
  }

  unhighlight() {
    if (this.viewerModeValue || this.isDragging) return
    
    const aircraftBody = this.element.querySelector('.aircraft-body')
    if (aircraftBody) {
      aircraftBody.setAttribute('fill', '#3b82f6')
      aircraftBody.setAttribute('stroke', '#1e40af')
      aircraftBody.setAttribute('stroke-width', '0.25')
    }
    this.element.removeAttribute('opacity')
  }

  mousedown(event) {
    if (this.viewerModeValue) return
    
    event.preventDefault()
    event.stopPropagation()
    
    this.isDragging = true
    
    const svg = this.element.closest("svg")
    const svgPoint = svg.createSVGPoint()
    svgPoint.x = event.clientX
    svgPoint.y = event.clientY
    
    const ctm = svg.getScreenCTM()
    if (ctm) {
      svgPoint.x = (event.clientX - ctm.e) / ctm.a
      svgPoint.y = (event.clientY - ctm.f) / ctm.d
    }
    
    this.startX = svgPoint.x
    this.startY = svgPoint.y
    
    const transform = this.element.getAttribute("transform") || ""
    const translateMatch = transform.match(/translate\(([^,]+),\s*([^)]+)\)/)
    if (translateMatch) {
      this.initialX = parseFloat(translateMatch[1])
      this.initialY = parseFloat(translateMatch[2])
    } else {
      this.initialX = 0
      this.initialY = 0
    }
    
    const rotateMatch = transform.match(/rotate\(([^)]+)\)/)
    this.initialRotation = rotateMatch ? parseFloat(rotateMatch[1]) : 0
    
    document.addEventListener("mousemove", this.mousemove.bind(this))
    document.addEventListener("mouseup", this.mouseup.bind(this))
    
    this.element.style.cursor = "grabbing"
    this.element.setAttribute('opacity', '0.85')
    
    const aircraftBody = this.element.querySelector('.aircraft-body')
    if (aircraftBody) {
      aircraftBody.setAttribute('fill', '#2563eb')
      aircraftBody.setAttribute('stroke', '#1e3a8a')
      aircraftBody.setAttribute('stroke-width', '0.4')
    }
  }

  mousemove(event) {
    if (this.viewerModeValue || this.startX === null) return
    
    event.preventDefault()
    event.stopPropagation()
    
    const svg = this.element.closest("svg")
    const svgPoint = svg.createSVGPoint()
    svgPoint.x = event.clientX
    svgPoint.y = event.clientY
    
    const ctm = svg.getScreenCTM()
    if (ctm) {
      svgPoint.x = (event.clientX - ctm.e) / ctm.a
      svgPoint.y = (event.clientY - ctm.f) / ctm.d
    }
    
    const deltaX = svgPoint.x - this.startX
    const deltaY = svgPoint.y - this.startY
    
    const newX = this.initialX + deltaX
    const newY = this.initialY + deltaY
    
    this.updateTransform(newX, newY, this.initialRotation)
  }

  mouseup(event) {
    if (this.viewerModeValue || this.startX === null) return
    
    event.preventDefault()
    event.stopPropagation()
    
    document.removeEventListener("mousemove", this.mousemove.bind(this))
    document.removeEventListener("mouseup", this.mouseup.bind(this))
    
    this.element.style.cursor = "move"
    this.isDragging = false
    
    this.element.removeAttribute('opacity')
    
    const aircraftBody = this.element.querySelector('.aircraft-body')
    if (aircraftBody) {
      aircraftBody.setAttribute('fill', '#3b82f6')
      aircraftBody.setAttribute('stroke', '#1e40af')
      aircraftBody.setAttribute('stroke-width', '0.25')
    }

    const transform = this.element.getAttribute("transform") || ""
    const translateMatch = transform.match(/translate\(([^,]+),\s*([^)]+)\)/)
    
    if (translateMatch) {
      const x = parseFloat(translateMatch[1])
      const y = parseFloat(translateMatch[2])
      
      this.savePosition(x, y)
    }
    
    this.startX = null
    this.startY = null
  }

  updateTransform(x, y, rotation) {
    const rotationValue = rotation || 0
    this.element.setAttribute("transform", `translate(${x}, ${y}) rotate(${rotationValue})`)
  }

  async savePosition(x, y) {
    const csrfToken = document.querySelector('meta[name="csrf-token"]')?.getAttribute("content")
    
    const params = new URLSearchParams()
    params.append("hangar_position[x]", x.toFixed(2))
    params.append("hangar_position[y]", y.toFixed(2))
    
    try {
      const response = await fetch(this.updateUrlValue, {
        method: "PATCH",
        headers: {
          "X-CSRF-Token": csrfToken,
          "Accept": "text/vnd.turbo-stream.html",
          "Content-Type": "application/x-www-form-urlencoded"
        },
        body: params.toString()
      })
      
      if (!response.ok) {
        console.error("Failed to save position:", response.statusText)
      } else {
        const html = await response.text()
        if (typeof Turbo !== 'undefined' && Turbo.renderStreamMessage) {
          Turbo.renderStreamMessage(html)
        } else if (window.Turbo && window.Turbo.renderStreamMessage) {
          window.Turbo.renderStreamMessage(html)
        }
      }
    } catch (error) {
      console.error("Error saving position:", error)
    }
  }

  disconnect() {
    document.removeEventListener("mousemove", this.mousemove.bind(this))
    document.removeEventListener("mouseup", this.mouseup.bind(this))
  }
}

