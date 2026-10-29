# frozen_string_literal: true

Decidim.menu :menu do |menu|
  if Rails.application.openheritage.menu[current_organization.host.to_sym].respond_to? :each
    Rails.application.openheritage.menu[current_organization.host.to_sym].each do |_tenant, item|
      options = {}
      options[:position] = item[:position].to_i if item[:position]
      options[:active] = item[:active].to_sym if item[:active]
      options[:icon_name] = item[:icon_name].to_s if item[:icon_name]
      menu.item I18n.t(item[:key], default: item[:key].to_s), item[:url], options
    end
  end
end
