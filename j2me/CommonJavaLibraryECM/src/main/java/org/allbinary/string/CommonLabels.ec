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
// package org.allbinary.string
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class CommonLabels : JObject
{
public:
   JString WIDTH_LABEL;
   JString HEIGHT_LABEL;
   JString END_LABEL;
   JString TOTAL_LABEL;
   JString INDEX_LABEL;
   JString START_LABEL;
   JString COMMAND_LABEL;
   JString NAME_LABEL;
   JString START;
   JString ELAPSED;
   JString CURRENT;
   JString NEXT;
   JString ITEM_LABEL;
   JString RESULT_;
   JString COLON_SEP;

   void jfields_CommonLabels()
   {
    this.WIDTH_LABEL = JR_lit(" Width: ");
    this.HEIGHT_LABEL = JR_lit(" Height: ");
    this.END_LABEL = JR_lit("End: ");
    this.TOTAL_LABEL = JR_lit("Total: ");
    this.INDEX_LABEL = JR_lit("index: ");
    this.START_LABEL = JR_lit("Start: ");
    this.COMMAND_LABEL = JR_lit("Command: ");
    this.NAME_LABEL = JR_lit("Name: ");
    this.START = this.START_LABEL;
    this.ELAPSED = JR_lit(" Elapsed: ");
    this.CURRENT = JR_lit(" Current: ");
    this.NEXT = JR_lit("Next");
    this.ITEM_LABEL = JR_lit("Item: ");
    this.RESULT_ = JR_lit("Result: ");
    this.COLON_SEP = JR_lit(": ");
   }

   CommonLabels jinit_CommonLabels_0()
   {
      jinit_JObject_0();
      jfields_CommonLabels();
      return this;
   }
};

CommonLabels CommonLabels_instance;

void CommonLabels_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CommonLabels_instance = (CommonLabels { }).jinit_CommonLabels_0();
}

CommonLabels CommonLabels_getInstance()
{
        return (CommonLabels_jclinit(), CommonLabels_instance);
}


