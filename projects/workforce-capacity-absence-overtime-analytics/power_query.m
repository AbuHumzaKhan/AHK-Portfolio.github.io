let
    Source = Csv.Document(File.Contents("data/processed/shift_attendance_clean.csv"),[Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Types = Table.TransformColumnTypes(Headers,{
        {"shift_date", type date},{"employee_id", type text},{"department", type text},
        {"site", type text},{"scheduled_hours", type number},{"actual_hours", type number},
        {"overtime_hours", type number},{"attendance_status", type text},
        {"workload_hours_estimate", type number},{"worked_flag", Int64.Type},
        {"absence_flag", Int64.Type},{"overtime_cost", type number},
        {"capacity_gap_hours", type number}})
in
    Types
