# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Settings Preferences Appearance' do
  describe 'GET /settings/preferences/appearance' do
    before { sign_in Fabricate(:user) }

    it 'renders recommended labels without leaking the label proc' do
      get settings_preferences_appearance_path

      expect(response.body)
        .to include('<span class="recommended">')
        .and not_include('#&lt;Proc')
        .and not_include('#<Proc')
    end
  end

  describe 'PUT /settings/preferences/appearance' do
    before { sign_in Fabricate(:user) }

    it 'gracefully handles invalid nested params' do
      put settings_preferences_appearance_path(user: 'invalid')

      expect(response)
        .to have_http_status(400)
    end
  end
end
