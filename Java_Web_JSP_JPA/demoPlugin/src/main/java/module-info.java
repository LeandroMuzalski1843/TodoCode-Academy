module com.leandromuzalski.demoplugin {
    requires javafx.controls;
    requires javafx.fxml;


    opens com.leandromuzalski.demoplugin to javafx.fxml;
    exports com.leandromuzalski.demoplugin;
}