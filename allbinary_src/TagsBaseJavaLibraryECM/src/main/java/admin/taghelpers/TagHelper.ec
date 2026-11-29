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
import "TagHelperInterface"
import "CommonStrings"

public class TagHelper : JObject
{
public:
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TagHelperInterface") || JObject::jimplements(jname);
   }

   void jfields_TagHelper()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   TagHelper jinit_TagHelper_0()
   {
      jinit_JObject_0();
      jfields_TagHelper();
      return this;
   }
};


void TagHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


