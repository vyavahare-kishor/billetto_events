require "rails_helper"

RSpec.describe Event, type: :model do
  describe "validations" do
    it "is valid with all required fields" do
      expect(build(:event)).to be_valid
    end

    it "requires billetto_id" do
      expect(build(:event, billetto_id: nil)).not_to be_valid
    end

    it "requires title" do
      expect(build(:event, title: nil)).not_to be_valid
    end

    it "requires startdate" do
      expect(build(:event, startdate: nil)).not_to be_valid
    end

    it "does not allow duplicate billetto_id" do
      create(:event, billetto_id: "123")
      expect(build(:event, billetto_id: "123")).not_to be_valid
    end
  end
end
