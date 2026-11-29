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
// package org.allbinary.logic.visual.transform.template.customizer.widgets.title
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TitleData : JObject
{
public:
   JString NAME;
   JString TEXT;
   JString VIEWNAMEKEY;
   int MAXLEN;

   void jfields_TitleData()
   {
    this.NAME = JR_lit("TITLE_NAME");
    this.TEXT = JR_lit("TITLE_TEXT");
    this.VIEWNAMEKEY = JR_lit("Title");
    this.MAXLEN = 255;
   }
   TitleData jinit_TitleData_0()
   {
      jinit_JObject_0();
      jfields_TitleData();
      {
      }
      return this;
   }
};

TitleData TitleData_instance;

void TitleData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TitleData_instance = (TitleData { }).jinit_TitleData_0();
}

TitleData TitleData_getInstance()
{
        return (TitleData_jclinit(), TitleData_instance);
}


