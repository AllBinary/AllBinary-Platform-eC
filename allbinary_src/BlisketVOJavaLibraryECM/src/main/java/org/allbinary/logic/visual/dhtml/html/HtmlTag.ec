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
// package org.allbinary.logic.visual.dhtml.html
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HashMap"
import "StdUtil"

public class HtmlTag : JObject
{
public:
   HashMap otherAttributes;
   HtmlTag jinit_HtmlTag_0()
   {
      StdUtil jtemp1;
      jinit_JObject_0();
      {
        jtemp1 = StdUtil_getInstance();
        this.otherAttributes = jtemp1.createHashMap();
      }
      return this;
   }
   virtual void addAttribute(JString key, JString value)
   {
        this.otherAttributes.put(key, value);
   }
};


void HtmlTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


