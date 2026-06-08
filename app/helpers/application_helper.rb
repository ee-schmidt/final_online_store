module ApplicationHelper
  def nav_link_class(controller_name)
    active = controller.controller_name == controller_name
    "nav-link#{' active' if active}"
  end

  def admin_section?
    controller.class.name.start_with?("Admin::")
  end
end
