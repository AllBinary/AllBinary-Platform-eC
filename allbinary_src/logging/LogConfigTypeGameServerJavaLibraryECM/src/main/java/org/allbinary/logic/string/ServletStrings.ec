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
// package org.allbinary.logic.string
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ServletStrings : JObject
{
public:
   JString DOPOST;
   JString DOGET;
   JString REQUEST_EXCEPTION;

   void jfields_ServletStrings()
   {
    this.DOPOST = JR_lit("doPost");
    this.DOGET = JR_lit("doGet");
    this.REQUEST_EXCEPTION = JR_lit("Request Failed");
   }

   ServletStrings jinit_ServletStrings_0()
   {
      jinit_JObject_0();
      jfields_ServletStrings();
      return this;
   }
};

ServletStrings ServletStrings_instance;

void ServletStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ServletStrings_instance = (ServletStrings { }).jinit_ServletStrings_0();
}

ServletStrings ServletStrings_getInstance()
{
        return (ServletStrings_jclinit(), ServletStrings_instance);
}


