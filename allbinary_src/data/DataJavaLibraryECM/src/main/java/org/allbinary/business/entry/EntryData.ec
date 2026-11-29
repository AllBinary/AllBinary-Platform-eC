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
// package org.allbinary.business.entry
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class EntryData : JObject
{
public:
   JString ID;
   JString ENCRYPTION;
   JString TIMECREATED;
   JString LASTMODIFIED;
   JString DEFAULT;
   JString SPECIAL;
   JString ENABLE;
   JString YES;
   JString NO;

   void jfields_EntryData()
   {
    this.ID = JR_lit("ENTRY_ID");
    this.ENCRYPTION = JR_lit("ENTRY_ENCRYPTION");
    this.TIMECREATED = JR_lit("ENTRY_TIMECREATED");
    this.LASTMODIFIED = JR_lit("ENTRY_LASTMODIFIED");
    this.DEFAULT = JR_lit("ENTRY_DEFAULT");
    this.SPECIAL = JR_lit("ENTRY_SPECIAL");
    this.ENABLE = JR_lit("ENTRY_ENABLE");
    this.YES = JR_lit("Yes");
    this.NO = JR_lit("No");
   }
   EntryData jinit_EntryData_0()
   {
      jinit_JObject_0();
      jfields_EntryData();
      {
      }
      return this;
   }
};

EntryData EntryData_instance;

void EntryData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EntryData_instance = (EntryData { }).jinit_EntryData_0();
}

EntryData EntryData_getInstance()
{
        return (EntryData_jclinit(), EntryData_instance);
}


