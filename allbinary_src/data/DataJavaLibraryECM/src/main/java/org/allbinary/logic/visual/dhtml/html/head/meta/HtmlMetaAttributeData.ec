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
// package org.allbinary.logic.visual.dhtml.html.head.meta
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class HtmlMetaAttributeData : JObject
{
public:
   int id;
   JString name;
   HtmlMetaAttributeData jinit_HtmlMetaAttributeData_2(int id, JString value)
   {
      jinit_JObject_0();
      {
        this.name = value;
        this.id = id;
      }
      return this;
   }
   virtual bool equals(HtmlMetaAttributeData htmlMetaAttributeData)
   {
        if (htmlMetaAttributeData.id == this.id) {
            return true;
        } else {
            return false;
        }
   }
   virtual JString toString()
   {
        return this.name;
   }
};


void HtmlMetaAttributeData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


