reportextension 50200 "Cetakan - Sales Invoice Ext" extends "Cetakan - Sales Invoice"
{
    dataset
    {
        add("Sales Invoice Header")
        {
            column(SJ_FIT; "SJ FIT") { }
        }
    }
}