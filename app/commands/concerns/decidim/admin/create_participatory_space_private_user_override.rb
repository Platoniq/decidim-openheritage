# frozen_string_literal: true

module Decidim
  module Admin
    # Sends a specific invitation email in the private spaces that have one.
    module CreateParticipatorySpacePrivateUserOverride
      # assembly slug => devise mailer template
      ASSEMBLY_INVITATIONS = {
        "soredicohort1" => "invite_private_user_soredi"
      }.freeze

      def self.instructions_for(space)
        return unless space.is_a?(Decidim::Assembly)

        ASSEMBLY_INVITATIONS[space.slug]
      end

      private

      def invitation_instructions
        CreateParticipatorySpacePrivateUserOverride.instructions_for(private_user_to) || super
      end
    end
  end
end
