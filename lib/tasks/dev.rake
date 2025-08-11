namespace :dev do
  desc "Configurar o ambiente de desenvolvimento"
  task setup: :environment do
    puts "Cadastrando Contatos"
    100.times do
      Contact.create!(
        name: Faker::Name.name,
        email: Faker::Internet.email,
        bithdate: Faker::Date.between(from: 65.years.ago, to: 18.years.ago)
      )
    end
    puts "Contatos cadastrados com sucesso!"
  end
end
