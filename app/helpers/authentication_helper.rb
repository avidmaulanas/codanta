module AuthenticationHelper
  # Render hidden anti-bot fields for forms that are reachable without login.
  def bot_protection_fields(purpose)
    safe_join(
      [
        content_tag(:div, class: "hidden", "aria-hidden": "true") do
          label_tag(:middle_name, "Leave this field blank", class: "hidden") +
            text_field_tag(:middle_name, nil, tabindex: -1, autocomplete: "off", class: "hidden")
        end,
        hidden_field_tag(:public_form_token, public_form_token(purpose))
      ]
    )
  end
end
