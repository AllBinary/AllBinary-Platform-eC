/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "CommonStrings"
import "CssProperty"
import "Node"
import "Document"

public class CssPropertyView : JObject
{
public:
   CommonStrings commonStrings;
   CssProperty cssProperty;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_CssPropertyView()
   {
    this.commonStrings = CommonStrings_getInstance();
   }
   CssPropertyView jinit_CssPropertyView_1_String(JString name)
   {
      jinit_JObject_0();
      jfields_CssPropertyView();
      {
        this.cssProperty = (CssProperty { }).jinit_CssProperty_1_String(name);
      }
      return this;
   }
   CssPropertyView jinit_CssPropertyView_1_Node(Node node)
   {
      jinit_JObject_0();
      jfields_CssPropertyView();
      {
        this.cssProperty = (CssProperty { }).jinit_CssProperty_1_Node(node);
      }
      return this;
   }
   CssPropertyView jinit_CssPropertyView_1_CssProperty(CssProperty cssProperty)
   {
      jinit_JObject_0();
      jfields_CssPropertyView();
      {
        this.cssProperty = cssProperty;
      }
      return this;
   }
   virtual CssProperty getProperty()
   {
        return this.cssProperty;
   }
   virtual Node toXmlNode(Document document)
   {
        return this.cssProperty.toXmlNode(document);
   }
};


void CssPropertyView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


