require "rails_helper"

RSpec.describe Users::CreateUserService do # rubocop:disable Metrics/BlockLength
  describe "#call" do # rubocop:disable Metrics/BlockLength
    let(:params) do
      {
        first_name: "Leidy",
        second_name: "Yurany",
        first_lastname: "Donado",
        second_lastname: "Rueda",
        email: "leidy@example.com",
        phone_number: "3233936633",
        age: 18,
        user_status_code: "USERACT"
      }
    end

    let(:contract_result) do
      instance_double(
        Dry::Validation::Result,
        success?: true,
        errors: double(to_h: {})
      )
    end

    let(:contract) { instance_double(Users::CreateUserContract) }
    let(:user) { instance_double(User, save!: true) }
    let(:repository) { instance_double(Users::UserRepository) }
    let(:unit_of_work) { instance_double(Orms::ActiveRecordUnitOfWork) }

    before do
      allow(contract).to receive(:call).with(params).and_return(contract_result)
      allow(repository).to receive(:create_user).with(params).and_return(user)
      allow(unit_of_work).to receive(:transaction).and_yield(unit_of_work)
      allow(unit_of_work).to receive(:repository).with(Users::UserRepository).and_return(repository)
    end

    it "creates a user through the repository" do
      service = described_class.new(contract: contract, unit_of_work: unit_of_work)

      result = service.call(params)

      expect(result).to eq(user)
    end

    it "supports the class call helper" do
      service = described_class.new(contract: contract, unit_of_work: unit_of_work)

      allow(described_class).to receive(:new).and_return(service)

      result = described_class.call(params)

      expect(result).to eq(user)
    end

    it "raises a readable validation error when params are invalid" do
      invalid_errors = double(to_h: {
                                email: ["debe tener un formato de correo electrónico válido"],
                                age: ["debe ser mayor o igual a 18 años"]
                              })
      invalid_result = instance_double(Dry::Validation::Result, success?: false, errors: invalid_errors)
      service = described_class.new(contract: contract, unit_of_work: unit_of_work)

      allow(contract).to receive(:call).with(params).and_return(invalid_result)

      expect do
        service.call(params)
      end.to raise_error do |error|
        expect(error.class.name).to eq("BaseError")
        expect(error.message).to eq(
          "email: debe tener un formato de correo electrónico válido, age: debe ser mayor o igual a 18 años"
        )
      end
    end
  end
end
