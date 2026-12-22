# frozen_string_literal: true

Rails.application.config.to_prepare do
  Decidim::ParticipatoryProcess.include(Decidim::ParticipatoryProcessOverride)
  Decidim::Forms::AnswerQuestionnaire.include(Decidim::Forms::AnswerQuestionnaireOverride)
  Decidim::Admin::CreateParticipatorySpacePrivateUser.prepend(Decidim::Admin::CreateParticipatorySpacePrivateUserOverride)
  Decidim::Assemblies::Admin::ParticipatorySpacePrivateUsersController.prepend(Decidim::Assemblies::Admin::ResendInvitationOverride)
end
