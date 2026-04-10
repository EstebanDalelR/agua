module ApplicationHelper
  def sidebar_link(label, path)
    active = current_page?(path)
    base = "block px-3 py-2 rounded-md text-sm"
    classes = active ? "#{base} bg-gray-800 text-white font-medium" : "#{base} text-gray-300 hover:bg-gray-800 hover:text-white"
    link_to label, path, class: classes
  end
end
