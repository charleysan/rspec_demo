require 'rails_helper'

RSpec.describe Order, type: :model do
  it 'can create an order with the default factory' do
    order = create(:order) #:order referes to "factory" folder for the blue prints of what we want, can also call the variable in other
    expect(order).to be_valid
  end
  it 'expects Order to be invalid if item_name is nill' do
    order = create(:order, item_name: nil)
    expect(order).to be_invalid
  end

  describe 'scopes' do
    describe '.is_cancelled' do
      it 'returns only cancelled orders' do
        cancelled_order = create(:order, cancelled: true)
        active_order = create(:order)

        result = Order.is_cancelled
        expect(result).to include(cancelled_order)
        expect(result).not_to include(active_order)
      end
    end
  end
  describe 'scopes' do
    describe '.active' do
      it 'returns not cancelled orders' do
        cancelled_order = create(:order, cancelled: true)
        active_order = create(:order)

        result = Order.active
        expect(result).to include(active_order)
        expect(result).not_to include(cancelled_order)
      end
    end
  end

  describe 'scopes' do
    describe '.sort_latest' do
      it 'returns only cancelled orders' do
        cancelled_order = create(:order, cancelled: true)
        active_order = create(:order)

        result = Order.cancelledexpect(result).to include(cancelled_order)
        
      end
    end
  end
  

end
