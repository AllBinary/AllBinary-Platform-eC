/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicTableInterface"
import "CommonStrings"

public class BasicTable : JObject
{
public:
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BasicTableInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicTable()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   BasicTable jinit_BasicTable_0()
   {
      jinit_JObject_0();
      jfields_BasicTable();
      return this;
   }
   virtual JString drop()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString create()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString restore()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString backup()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void BasicTable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


