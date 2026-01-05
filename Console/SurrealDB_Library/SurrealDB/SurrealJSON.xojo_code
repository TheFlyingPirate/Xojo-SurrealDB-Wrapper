#tag Class
Protected Class SurrealJSON
Inherits JSONItem
	#tag Method, Flags = &h0
		Sub Add(value As Variant)
		  // Calling the overridden superclass method.
		  // Calling the overridden superclass method.
		  if value isa Record then
		    Super.Add("__SURREAL_RECORD_"+Record(value).id +"__SURREAL_RECORD")
		  else
		    Super.Add(Value)
		  end
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub AddAt(index As Integer, value As Variant)
		  if value isa Record then
		    Super.AddAt(index,"__SURREAL_RECORD_"+Record(value).id +"__SURREAL_RECORD")
		  else
		    Super.AddAt(index,Value)
		  end
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function ToString() As String
		  Dim options as new JSONOptions
		  options.Compact = true
		  // Calling the overridden superclass method.
		  Var returnValue as String = Super.ToString(options)
		  
		  return returnValue.ReplaceAll(""""+"__SURREAL_RECORD_","").ReplaceAll("__SURREAL_RECORD"+"""","")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function ToString(options As JSONOptions) As String
		  // Calling the overridden superclass method.
		  Var returnValue as String = Super.ToString(options)
		  
		  return returnValue.ReplaceAll(""""+"__SURREAL_RECORD_","").ReplaceAll("__SURREAL_RECORD"+"""","")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Value(key As String, assigns Value As Variant)
		  // Calling the overridden superclass method.
		  if value isa Record then
		    Super.Value(key) = "__SURREAL_RECORD_"+Record(value).id +"__SURREAL_RECORD"
		  else
		    Super.Value(key) = Value
		  end
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ValueAt(index As Integer, Assigns value As Variant)
		  // Calling the overridden superclass method.
		  if value isa Record then
		    Super.Value(index) = "__SURREAL_RECORD_"+Record(value).id +"__SURREAL_RECORD"
		  else
		    Super.Value(index) = Value
		  end
		End Sub
	#tag EndMethod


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
			Name="ToString"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
