#tag Class
Protected Class SurrealDBPreparedStatement
Implements PreparedSQLStatement
	#tag Method, Flags = &h0
		Sub Bind(index As Integer, value As Variant)
		  BoundValues.Value(index) = value
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Bind(index As Integer, value As Variant, type As Integer)
		  // Part of the PreparedSQLStatement interface.
		  
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Bind(name as String, value as Variant)
		  If name.Left(1) = ":" Then name = name.Mid(2)
		  BoundValues.Value(name) = value
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Bind(values() As Variant)
		  // Part of the PreparedSQLStatement interface.
		  
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub BindType(types() As Integer)
		  // Part of the PreparedSQLStatement interface.
		  
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub BindType(index As Integer, type As Integer)
		  // Part of the PreparedSQLStatement interface.
		  
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Constructor(conn As SurrealDBConnection, statement As String)
		  Me.Connection = conn
		  Me.SQL = statement
		  Me.BoundValues = New Dictionary
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ExecuteSQL(ParamArray values() As Variant)
		  ExecuteSQL(values)
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ExecuteSQL(values() As Variant)
		  Dim finalSQL As String = SQL
		  
		  If values <> Nil Then
		    For i As Integer = 0 To values.LastIndex
		      BoundValues.Value(i) = values(i)
		    Next
		  End If
		  
		  Dim parts() As String = finalSQL.Split("?")
		  Dim resultSQL As String = ""
		  
		  Dim paramIndex As Integer = 0
		  For i As Integer = 0 To parts.LastIndex
		    resultSQL = resultSQL + parts(i)
		    If i < parts.LastIndex Then
		      Dim val As Variant = BoundValues.Lookup(paramIndex, Nil)
		      resultSQL = resultSQL + FormatValue(val)
		      paramIndex = paramIndex + 1
		    End If
		  Next
		  
		  Connection.ExecuteSQL(resultSQL)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function FormatValue(v as Variant) As String
		  If v.IsNull Then Return "NULL"
		  Select Case v.Type
		  Case Variant.TypeString
		    Return "'" + v.StringValue.ReplaceAll("'", "'\'" ) + "'"
		  Case Variant.TypeInteger, Variant.TypeDouble, Variant.TypeSingle, Variant.TypeLong
		    Return v.StringValue
		  Case Variant.TypeBoolean
		    Return If(v.BooleanValue, "true", "false")
		  Else
		    Return "'" + v.StringValue + "'"
		  End Select
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function SelectSQL(ParamArray values() As Variant) As RowSet
		   Return SelectSQL(values)
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function SelectSQL(values() as Variant) As RowSet
		  Dim finalSQL As String = SQL
		  
		  If values <> Nil Then
		    For i As Integer = 0 To values.LastIndex
		      BoundValues.Value(i) = values(i)
		    Next
		  End If
		  
		  Dim parts() As String = finalSQL.Split("?")
		  Dim resultSQL As String = ""
		  
		  Dim paramIndex As Integer = 0
		  For i As Integer = 0 To parts.LastIndex
		    resultSQL = resultSQL + parts(i)
		    If i < parts.LastIndex Then
		      Dim val As Variant = BoundValues.Lookup(paramIndex, Nil)
		      resultSQL = resultSQL + FormatValue(val)
		      paramIndex = paramIndex + 1
		    End If
		  Next
		  
		  Return Connection.SelectSQL(resultSQL)
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, CompatibilityFlags = (TargetConsole and (Target32Bit or Target64Bit)) or  (TargetWeb and (Target32Bit or Target64Bit)) or  (TargetDesktop and (Target32Bit or Target64Bit))
		Attributes( Deprecated = "ExecuteSQL" )  Sub SQLExecute(ParamArray bindItems As Variant)
		  // Part of the PreparedSQLStatement interface.
		  
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0, CompatibilityFlags = (TargetConsole and (Target32Bit or Target64Bit)) or  (TargetWeb and (Target32Bit or Target64Bit)) or  (TargetDesktop and (Target32Bit or Target64Bit))
		Attributes( Deprecated = "SelectSQL" )  Function SQLSelect(ParamArray bindItems As Variant) As RecordSet
		  // Part of the PreparedSQLStatement interface.
		  
		  
		End Function
	#tag EndMethod


	#tag Property, Flags = &h0
		BoundValues As Dictionary
	#tag EndProperty

	#tag Property, Flags = &h0
		Connection As SurrealDBConnection
	#tag EndProperty

	#tag Property, Flags = &h0
		SQL As String
	#tag EndProperty


	#tag ViewBehavior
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
			Name="SQL"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
