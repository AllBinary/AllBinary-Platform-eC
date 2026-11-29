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
// package org.allbinary.business.init.db
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DbInitInfo"

public class HistoryDbInitInfo : DbInitInfo
{
public:
   HistoryDbInitInfo jinit_HistoryDbInitInfo_0()
   {
      {
        jinit_DbInitInfo_2((HistoryDbInitInfo_jclinit(), HistoryDbInitInfo_INITFILE), true);
      }
      return this;
   }
   HistoryDbInitInfo jinit_HistoryDbInitInfo_1(bool read)
   {
      {
        jinit_DbInitInfo_2((HistoryDbInitInfo_jclinit(), HistoryDbInitInfo_INITFILE), read);
      }
      return this;
   }
};

JString HistoryDbInitInfo_INITFILE;

void HistoryDbInitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   HistoryDbInitInfo_INITFILE = JR_lit("historydbinitdata.dat");
}


