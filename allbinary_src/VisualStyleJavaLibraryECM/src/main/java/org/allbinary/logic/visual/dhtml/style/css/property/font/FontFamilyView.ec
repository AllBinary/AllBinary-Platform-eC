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
// package org.allbinary.logic.visual.dhtml.style.css.property.font
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CssPropertyView"
import "CssProperty"
import "FontFamilyData"
import "Node"

public class FontFamilyView : CssPropertyView
{
public:
   FontFamilyView jinit_FontFamilyView_0()
   {
      FontFamilyData jtemp1;
      {
        jtemp1 = FontFamilyData_getInstance();
        jinit_CssPropertyView_1_CssProperty((CssProperty { }).jinit_CssProperty_1_String(jtemp1.VALUE));
      }
      return this;
   }
   FontFamilyView jinit_FontFamilyView_1(Node node)
   {
      {
        jinit_CssPropertyView_1_CssProperty((CssProperty { }).jinit_CssProperty_1_Node(node));
      }
      return this;
   }
};


void FontFamilyView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


