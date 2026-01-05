#tag Class
Protected Class App
Inherits ConsoleApplication
	#tag Event
		Function Run(args() as String) As Integer
		  Dim dc as Database = new SurrealDB.SurrealDBConnection("http://server.maigatter.net",10001,"test","test","root","Football1611")
		  dc.Connect()
		  Dim rs as RowSet = dc.SelectSQL("SELECT * FROM test")
		  for each row as DatabaseRow in rs
		    print(row.Column("name"))
		  next
		  Dim a as string = Input()
		  
		End Function
	#tag EndEvent


	#tag ViewBehavior
	#tag EndViewBehavior
End Class
#tag EndClass
