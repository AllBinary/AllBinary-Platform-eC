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
// package org.allbinary.logic.visual.dhtml.html.table
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"

public class HtmlTableData : JObject
{
public:
   JString LEFT;
   JString RIGHT;
   JString NONE;
   JString TOP;
   JString BOTTOM;
   JString TOPBOT;
   JString SIDES;
   JString ALL;
   JString BORDERED;
   JString BASIC;
   JString ROWS;
   JString * FRAMES;

   void jfields_HtmlTableData()
   {
      CommonStrings jtemp1;
      CommonStrings jtemp2;
    jtemp1 = CommonStrings_getInstance();
    this.LEFT = jtemp1.LEFT;
    jtemp2 = CommonStrings_getInstance();
    this.RIGHT = jtemp2.RIGHT;
    this.NONE = JR_lit("none");
    this.TOP = JR_lit("top");
    this.BOTTOM = JR_lit("bottom");
    this.TOPBOT = JR_lit("topbot");
    this.SIDES = JR_lit("sides");
    this.ALL = JR_lit("all");
    this.BORDERED = JR_lit("border");
    this.BASIC = JR_lit("basic");
    this.ROWS = JR_lit("rows");
    this.FRAMES = ((JString *) JR_arrayOfRef(7, this.NONE, this.TOP, this.BOTTOM, this.TOPBOT, this.SIDES, this.ALL, this.BORDERED));
   }

   HtmlTableData jinit_HtmlTableData_0()
   {
      jinit_JObject_0();
      jfields_HtmlTableData();
      return this;
   }
};

HtmlTableData HtmlTableData_instance;

void HtmlTableData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HtmlTableData_instance = (HtmlTableData { }).jinit_HtmlTableData_0();
}

HtmlTableData HtmlTableData_getInstance()
{
        return (HtmlTableData_jclinit(), HtmlTableData_instance);
}


