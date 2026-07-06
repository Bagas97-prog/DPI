codeunit 50202 "Posted Sales Invoice CI IT"
{
    Permissions = TableData "Sales Invoice Header" = RIMD;
    procedure UpdateSJFIT(InvoiceNo: Code[20]; NewRemark: Text)
    var
        SIH: Record "Sales Invoice Header";
    begin
        if SIH.Get(InvoiceNo) then begin
            SIH."SJ FIT" := NewRemark;
            SIH.Modify();
        end;
    end;
}
