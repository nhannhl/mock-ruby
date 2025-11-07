module ApplicationHelper
  def nav_link(name, path)
    class_name = current_page?(path) ? "font-bold text-blue-600" : ""
    link_to name, path, class: class_name
  end
end
