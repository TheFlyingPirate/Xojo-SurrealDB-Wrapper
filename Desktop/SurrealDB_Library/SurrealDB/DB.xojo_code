#tag Class
Protected Class DB
	#tag Method, Flags = &h0
		Sub Constructor(host as string, port as integer, db as string, ns as string, user as string, password as string)
		  me.host = host
		  me.port = port
		  me.user = user
		  me.password = password
		  me.db = db
		  me.ns = ns
		  Connection = new DBConn(user,password)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ExecuteSQL(sql As String)
		  Dim s as string = FetchSQL(sql)
		  //System.DebugLog(s)
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function FetchFirstJSON(sql as string) As JSONItem
		  return FetchJSON(sql).ValueAt(0)
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function FetchJSON(sql as string) As JSONItem
		  //System.DebugLog(sql)
		  Dim connectionURL As String = host + ":" + port.ToString + "/sql"
		  Connection.RequestHeader("Authorization") ="Basic " + EncodeBase64(user +":" + password,0)
		  Connection.RequestHeader("Surreal-NS") = ns
		  Connection.RequestHeader("Surreal-DB") = db
		  Connection.RequestHeader("Accept") = "application/json"
		  Connection.SetRequestContent(sql,"text/plain")
		  Dim err as integer = 0
		  Dim rs as String = ""
		  while err=0 
		    #Pragma BreakOnExceptions Off
		    Try
		      rs = Connection.SendSync("POST", connectionURL)
		      err=1
		    Catch ex as RunTimeException
		      System.DebugLog(ex.Message)
		    end try
		    #Pragma BreakOnExceptions Default
		  wend
		  Dim ji As new JSONItem
		  ji.Load(rs)
		  ji=ji.Value(0)
		  ji=ji.value("result")
		  return ji
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function FetchSQL(sql as string) As String
		  //System.DebugLog(sql)
		  Dim connectionURL As String = host + ":" + port.ToString + "/sql"
		  Connection.RequestHeader("Authorization") ="Basic " + EncodeBase64(user +":" + password,0)
		  Connection.RequestHeader("Surreal-NS") = ns
		  Connection.RequestHeader("Surreal-DB") = db
		  Connection.RequestHeader("Accept") = "application/json"
		  Connection.SetRequestContent(sql,"text/plain")
		  while true
		    #Pragma BreakOnExceptions Off
		    try
		      return Connection.SendSync("POST", connectionURL)
		    Catch RuntimeException
		    End Try
		    #Pragma BreakOnExceptions Default
		  wend
		  
		End Function
	#tag EndMethod


	#tag Property, Flags = &h21
		Private Connection As DBConn
	#tag EndProperty

	#tag Property, Flags = &h0
		db As String
	#tag EndProperty

	#tag Property, Flags = &h0
		host As String
	#tag EndProperty

	#tag Property, Flags = &h0
		ns As String
	#tag EndProperty

	#tag Property, Flags = &h0
		password As String
	#tag EndProperty

	#tag Property, Flags = &h0
		port As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		user As String
	#tag EndProperty


	#tag ViewBehavior
		#tag ViewProperty
			Name="Name"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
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
			Name="Super"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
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
			Name="Top"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="host"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="user"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="port"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="password"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="db"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="ns"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
