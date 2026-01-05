#tag Class
Protected Class SurrealDBConnection
Inherits Database
	#tag Method, Flags = &h0
		Sub AddRow(tableName as String, row as DatabaseRow)
		  Call AddRow(tableName, row, "")
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function AddRow(tableName As String, row As DatabaseRow, idColumnName As String = "") As Integer
		  Dim keys() As String
		  Dim values() As String
		  
		  // Iterate through DatabaseRow columns directly
		  Dim names() As String 
		  For i as integer = 0 to row.ColumnCount
		    names.add(row.ColumnAt(i).Name)
		  next
		  For Each name As String In names
		    keys.AddRow(name)
		    Dim col As DatabaseColumn = row.Column(name)
		    Dim v As Variant = col.Value
		    
		    Dim valStr As String
		    If v.IsNull Then
		      valStr = "NULL"
		    Else
		      Select Case v.Type
		      Case Variant.TypeString
		        valStr = "'" + v.StringValue.ReplaceAll("'", "'\'" ) + "'"
		      Case Variant.TypeInteger, Variant.TypeDouble, Variant.TypeSingle, Variant.TypeLong
		        valStr = v.StringValue
		      Case Variant.TypeBoolean
		        valStr = if(v.BooleanValue, "true", "false")
		      Else
		        valStr = "'" + v.StringValue + "'"
		      End Select
		    End If
		    values.AddRow(valStr)
		  Next
		  
		  Dim sql As String = "INSERT INTO " + tableName + " (" + Join(keys, ", ") + ") VALUES (" + Join(values, ", ") + ")"
		  Dim result As JSONItem = surrealDB.FetchJSON(sql)
		  Dim firstObj As JSONItem
		  If idColumnName <> "" And result <> Nil And result.Count > 0 Then
		    
		    if result.IsArray Then firstObj = result.ValueAt(0)
		  Else 
		    firstObj = result
		    If firstObj.HasName("id") Then
		      Dim idStr As String = firstObj.Value("id")
		      Dim colonPos As Integer = idStr.IndexOf(":")
		      if colonPos > -1 Then idStr = idStr.Mid(colonPos + 2)
		      If IsNumeric(idStr) Then Return idStr.ToInteger
		    End If
		  End If
		  
		  Return 0
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub BeginTransaction()
		  surrealDB.ExecuteSQL("BEGIN TRANSACTION")
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Close()
		  surrealDB = Nil
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub CommitTransaction()
		  surrealDB.ExecuteSQL("COMMIT TRANSACTION")
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Connect()
		  if ns = "" then
		    ns = DatabaseName
		  end
		  if port = -1 then
		    port = 8080
		  end
		  surrealDB = new DB(host,port,DatabaseName,NS,UserName,Password)
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Constructor()
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Constructor(host as string, port as integer, ns as string, db as string, user as string, password as string)
		  self.host = host
		  self.port = port
		  self.ns = ns
		  self.DatabaseName = db
		  self.UserName = user
		  self.Password = password
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ExecuteSQL(command As String, ParamArray values() As Variant)
		  Dim sql As String = command
		  
		  // Basic parameter substitution for ? placeholders
		  If values.LastIndex > -1 Then
		    For Each v As Variant In values
		      Dim valStr As String
		      Select Case v.Type
		      Case Variant.TypeString
		        valStr = "'" + v.StringValue.ReplaceAll("'", "'\'") + "'"
		      Case Variant.TypeInteger, Variant.TypeDouble, Variant.TypeSingle, Variant.TypeLong
		        valStr = v.StringValue
		      Case Variant.TypeBoolean
		        valStr = If(v.BooleanValue, "true", "false")
		      Case Variant.TypeNil
		        valStr = "NULL"
		      Else
		        valStr = "'" + v.StringValue + "'"
		      End Select
		      
		      Dim pos As Integer = sql.IndexOf("?")
		      If pos > -1 Then
		        sql = sql.Left(pos) + valStr + sql.Mid(pos + 1)
		      End If
		    Next
		  End If
		  
		  surrealDB.ExecuteSQL(sql)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ExecuteSQL(command As String, values() As Variant)
		  Dim sql As String = command
		  
		  // Basic parameter substitution for ? placeholders
		  If values.LastIndex > -1 Then
		    For Each v As Variant In values
		      Dim valStr As String
		      Select Case v.Type
		      Case Variant.TypeString
		        valStr = "'" + v.StringValue.ReplaceAll("'", "'\'") + "'"
		      Case Variant.TypeInteger, Variant.TypeDouble, Variant.TypeSingle, Variant.TypeLong
		        valStr = v.StringValue
		      Case Variant.TypeBoolean
		        valStr = If(v.BooleanValue, "true", "false")
		      Case Variant.TypeNil
		        valStr = "NULL"
		      Else
		        valStr = "'" + v.StringValue + "'"
		      End Select
		      
		      Dim pos As Integer = sql.IndexOf("?")
		      If pos > -1 Then
		        sql = sql.Left(pos) + valStr + sql.Mid(pos + 1)
		      End If
		    Next
		  End If
		  
		  surrealDB.ExecuteSQL(sql)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function Prepare(statement As String) As PreparedSQLStatement
		    Return New SurrealDBPreparedStatement(Me, statement)
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub RollbackTransaction()
		    surrealDB.ExecuteSQL("CANCEL TRANSACTION")
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function SelectSQL(command As String, ParamArray values() As Variant) As RowSet
		  Dim sql As String = command
		  
		  // Basic parameter substitution for ? placeholders
		  If values.LastIndex > -1 Then
		    For Each v As Variant In values
		      Dim valStr As String
		      Select Case v.Type
		      Case Variant.TypeString
		        valStr = "'" + v.StringValue.ReplaceAll("'", "'\'") + "'"
		      Case Variant.TypeInteger, Variant.TypeDouble, Variant.TypeSingle, Variant.TypeLong
		        valStr = v.StringValue
		      Case Variant.TypeBoolean
		        valStr = If(v.BooleanValue, "true", "false")
		      Case Variant.TypeNil
		        valStr = "NULL"
		      Else
		        valStr = "'" + v.StringValue + "'"
		      End Select
		      
		      Dim pos As Integer = sql.IndexOf("?")
		      If pos > -1 Then
		        sql = sql.Left(pos) + valStr + sql.Mid(pos + 1)
		      End If
		    Next
		  End If
		  
		  // Fetch JSON from SurrealDB
		  Dim jsonResult As JSONItem = surrealDB.FetchJSON(sql)
		  
		  // Use in-memory SQLite to return a valid RowSet
		  Dim memDB As New SQLiteDatabase
		  If Not memDB.Connect Then Return Nil
		  
		  If jsonResult = Nil Or jsonResult.Count = 0 Then
		    Return memDB.SelectSQL("SELECT 1 WHERE 0")
		  End If
		  
		  // Normalize result to Array
		  Dim dataArray As JSONItem
		  If jsonResult.IsArray Then
		    dataArray = jsonResult
		  Else
		    dataArray = New JSONItem
		    dataArray.Add(jsonResult)
		  End If
		  
		  If dataArray.Count = 0 Then Return memDB.SelectSQL("SELECT 1 WHERE 0")
		  
		  // Determine columns from first record
		  Dim firstRow As JSONItem = dataArray.ValueAt(0)
		  Dim keys() As String
		  Dim names() As String = firstRow.Names
		  For Each name As String In names
		    keys.AddRow(name)
		  Next
		  
		  // Create Table
		  Dim colDefs() As String
		  For Each key As String In keys
		    colDefs.AddRow(key + " TEXT")
		  Next
		  
		  memDB.ExecuteSQL("CREATE TABLE result (" + Join(colDefs, ",") + ")")
		  
		  // Insert Data
		  memDB.ExecuteSQL("BEGIN TRANSACTION")
		  For i As Integer = 0 To dataArray.Count - 1
		    Dim row As JSONItem = dataArray.ValueAt(i)
		    Dim vals() As String
		    For Each key As String In keys
		      If row.HasName(key) Then
		        vals.AddRow("'" + row.Value(key).StringValue.ReplaceAll("'", "''") + "'")
		      Else
		        vals.AddRow("NULL")
		      End If
		    Next
		    memDB.ExecuteSQL("INSERT INTO result (" + Join(keys, ",") + ") VALUES (" + Join(vals, ",") + ")")
		  Next
		  memDB.ExecuteSQL("COMMIT")
		  
		  Return memDB.SelectSQL("SELECT * FROM result")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function SelectSQL(command As String, values() As Variant) As RowSet
		  Dim sql As String = command
		  
		  // Basic parameter substitution for ? placeholders
		  If values.LastIndex > -1 Then
		    For Each v As Variant In values
		      Dim valStr As String
		      Select Case v.Type
		      Case Variant.TypeString
		        valStr = "'" + v.StringValue.ReplaceAll("'", "'\'") + "'"
		      Case Variant.TypeInteger, Variant.TypeDouble, Variant.TypeSingle, Variant.TypeLong
		        valStr = v.StringValue
		      Case Variant.TypeBoolean
		        valStr = If(v.BooleanValue, "true", "false")
		      Case Variant.TypeNil
		        valStr = "NULL"
		      Else
		        valStr = "'" + v.StringValue + "'"
		      End Select
		      
		      Dim pos As Integer = sql.IndexOf("?")
		      If pos > -1 Then
		        sql = sql.Left(pos) + valStr + sql.Mid(pos + 1)
		      End If
		    Next
		  End If
		  
		  // Fetch JSON from SurrealDB
		  Dim jsonResult As JSONItem = surrealDB.FetchJSON(sql)
		  
		  // Use in-memory SQLite to return a valid RowSet
		  Dim memDB As New SQLiteDatabase
		  If Not memDB.Connect Then Return Nil
		  
		  If jsonResult = Nil Or jsonResult.Count = 0 Then
		    Return memDB.SelectSQL("SELECT 1 WHERE 0")
		  End If
		  
		  // Normalize result to Array
		  Dim dataArray As JSONItem
		  If jsonResult.IsArray Then
		    dataArray = jsonResult
		  Else
		    dataArray = New JSONItem
		    dataArray.Add(jsonResult)
		  End If
		  
		  If dataArray.Count = 0 Then Return memDB.SelectSQL("SELECT 1 WHERE 0")
		  
		  // Determine columns from first record
		  Dim firstRow As JSONItem = dataArray.ValueAt(0)
		  Dim keys() As String
		  Dim names() As String = firstRow.Names
		  For Each name As String In names
		    keys.AddRow(name)
		  Next
		  
		  // Create Table
		  Dim colDefs() As String
		  For Each key As String In keys
		    colDefs.AddRow(key + " TEXT")
		  Next
		  
		  memDB.ExecuteSQL("CREATE TABLE result (" + Join(colDefs, ",") + ")")
		  
		  // Insert Data
		  memDB.ExecuteSQL("BEGIN TRANSACTION")
		  For i As Integer = 0 To dataArray.Count - 1
		    Dim row As JSONItem = dataArray.ValueAt(i)
		    Dim vals() As String
		    For Each key As String In keys
		      If row.HasName(key) Then
		        vals.AddRow("'" + row.Value(key).StringValue.ReplaceAll("'", "''") + "'")
		      Else
		        vals.AddRow("NULL")
		      End If
		    Next
		    memDB.ExecuteSQL("INSERT INTO result (" + Join(keys, ",") + ") VALUES (" + Join(vals, ",") + ")")
		  Next
		  memDB.ExecuteSQL("COMMIT")
		  
		  Return memDB.SelectSQL("SELECT * FROM result")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function TableColumns(tableName As String) As RowSet
		  Dim json As JSONItem = surrealDB.FetchJSON("INFO FOR TABLE " + tableName)
		  
		  Dim memDB As New SQLiteDatabase
		  If Not memDB.Connect Then Return Nil
		  memDB.ExecuteSQL("CREATE TABLE columns (ColumnName TEXT, Type TEXT, IsPrimary BOOLEAN, NotNull BOOLEAN)")
		  
		  If json <> Nil And json.HasName("fields") Then
		    Dim fieldsObj As JSONItem = json.Value("fields")
		    Dim names() As String = fieldsObj.Names
		    
		    memDB.ExecuteSQL("BEGIN TRANSACTION")
		    For Each name As String In names
		      Dim def As String = fieldsObj.Value(name)
		      Dim typeStr As String = "String"
		      
		      Dim parts() As String = def.Split(" ")
		      Dim typeIndex As Integer = parts.IndexOf("TYPE")
		      If typeIndex > -1 And typeIndex < parts.LastIndex Then
		        typeStr = parts(typeIndex + 1)
		      End If
		      
		      memDB.ExecuteSQL("INSERT INTO columns (ColumnName, Type) VALUES ('" + name + "', '" + typeStr + "')")
		    Next
		    memDB.ExecuteSQL("COMMIT")
		  End If
		  
		  Return memDB.SelectSQL("SELECT * FROM columns")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function TableIndexes(tableName As String) As RowSet
		  // Calling the overridden superclass method.
		  Var returnValue as RowSet = Super.TableIndexes(tableName)
		  Dim json As JSONItem = surrealDB.FetchJSON("INFO FOR TABLE " + tableName)
		  
		  Dim memDB As New SQLiteDatabase
		  If Not memDB.Connect Then Return Nil
		  memDB.ExecuteSQL("CREATE TABLE indexes (IndexName TEXT, TableName TEXT)")
		  
		  If json <> Nil And json.HasName("indexes") Then
		    Dim idxObj As JSONItem = json.Value("indexes")
		    Dim names() As String = idxObj.Names
		    
		    memDB.ExecuteSQL("BEGIN TRANSACTION")
		    For Each name As String In names
		      memDB.ExecuteSQL("INSERT INTO indexes (IndexName, TableName) VALUES ('" + name.ReplaceAll("'", "''") + "', '" + tableName + "')")
		    Next
		    memDB.ExecuteSQL("COMMIT")
		  End If
		  
		  Return memDB.SelectSQL("SELECT * FROM indexes")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function Tables() As RowSet
		  Dim json As JSONItem = surrealDB.FetchJSON("INFO FOR DB")
		  
		  Dim memDB As New SQLiteDatabase
		  If Not memDB.Connect Then Return Nil
		  memDB.ExecuteSQL("CREATE TABLE tables (TableName TEXT)")
		  
		  If json <> Nil And json.HasName("tables") Then
		    Dim tablesObj As JSONItem = json.Value("tables")
		    Dim names() As String = tablesObj.Names
		    
		    memDB.ExecuteSQL("BEGIN TRANSACTION")
		    For Each name As String In names
		      memDB.ExecuteSQL("INSERT INTO tables (TableName) VALUES ('" + name.ReplaceAll("'", "''") + "')")
		    Next
		    memDB.ExecuteSQL("COMMIT")
		  End If
		  
		  Return memDB.SelectSQL("SELECT * FROM tables")
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		DatabaseName As String
	#tag EndProperty

	#tag Property, Flags = &h0
		Host As String
	#tag EndProperty

	#tag Property, Flags = &h0
		NS As String
	#tag EndProperty

	#tag Property, Flags = &h0
		Password As String
	#tag EndProperty

	#tag Property, Flags = &h0
		port As Integer = -1
	#tag EndProperty

	#tag Property, Flags = &h21
		Private surrealDB As SurrealDB.DB
	#tag EndProperty

	#tag Property, Flags = &h0
		Tag As Variant
	#tag EndProperty

	#tag Property, Flags = &h0
		UserName As String
	#tag EndProperty


	#tag ViewBehavior
		#tag ViewProperty
			Name="DatabaseName"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="Host"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="Index"
			Visible=true
			Group="ID"
			InitialValue="-2147483648"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Left"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Name"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Password"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="Super"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Top"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="UserName"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="DatabaseName"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="NS"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="port"
			Visible=false
			Group="Behavior"
			InitialValue="-1"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
