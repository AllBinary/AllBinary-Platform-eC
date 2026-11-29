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
import "ModifyTableInterface"
import "CommonStrings"
import "TagStrings"

public class ModifyTable : JObject
{
public:
   CommonStrings commonStrings;
   TagStrings tagStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ModifyTableInterface") || JObject::jimplements(jname);
   }

   void jfields_ModifyTable()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.tagStrings = TagStrings_getInstance();
   }

   ModifyTable jinit_ModifyTable_0()
   {
      jinit_JObject_0();
      jfields_ModifyTable();
      return this;
   }
   virtual JString insert()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString delete_()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual JString update()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void ModifyTable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


