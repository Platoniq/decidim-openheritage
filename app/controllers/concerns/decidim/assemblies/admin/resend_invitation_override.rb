# frozen_string_literal: true

module Decidim
  module Assemblies
    module Admin
      # Resends the assembly specific invitation email, when there is one.
      module ResendInvitationOverride
        def resend_invitation
          instructions = Decidim::Admin::CreateParticipatorySpacePrivateUserOverride.instructions_for(current_participatory_space)
          return super if instructions.blank?

          enforce_permission_to :invite, :space_private_user, private_user: @private_user
          Decidim::InviteUserAgain.call(@private_user.user, instructions)
          flash[:notice] = I18n.t("users.resend_invitation.success", scope: "decidim.admin")

          redirect_to after_destroy_path
        end
      end
    end
  end
end
