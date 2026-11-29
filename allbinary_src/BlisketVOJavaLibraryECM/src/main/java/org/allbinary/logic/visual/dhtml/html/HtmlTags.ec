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
import "BasicArrayList"
import "BasicArrayListD"
import "HtmlTag"

public class HtmlTags : JObject
{
public:
   BasicArrayList htmlTagVector;
   HtmlTags jinit_HtmlTags_0()
   {
      jinit_JObject_0();
      {
        this.htmlTagVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual HtmlTag get_(int index)
   {
        return ((HtmlTag)(this.htmlTagVector.get_(index)));
   }
   virtual void add(HtmlTag htmlTag)
   {
        this.htmlTagVector.add(htmlTag);
   }
   virtual int size()
   {
        return this.htmlTagVector.size();
   }
};


void HtmlTags_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


