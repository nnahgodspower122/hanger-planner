module ApplicationHelper
  def status_badge_class(status)
    case status&.to_s&.downcase
    when "in_service", "active", "ready"
      "bg-green-100 text-green-800 border border-green-200"
    when "maintenance", "servicing"
      "bg-yellow-100 text-yellow-800 border border-yellow-200"
    when "planned", "scheduled"
      "bg-blue-100 text-blue-800 border border-blue-200"
    when "waiting", "pending"
      "bg-amber-100 text-amber-800 border border-amber-200"
    when "inactive", "retired"
      "bg-red-100 text-red-800 border border-red-200"
    else
      "bg-slate-100 text-slate-800 border border-slate-200"
    end
  end
end
