package model;

public class MenuFoodItem extends FoodItem {
    public MenuFoodItem(int id, String name, double price) {
        super(id, name, price);
    }

    @Override
    public String getType() {
        return "MENU_ITEM";
    }
}
