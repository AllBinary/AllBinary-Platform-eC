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

public class StaticPagesDbInitInfo : DbInitInfo
{
public:
   StaticPagesDbInitInfo jinit_StaticPagesDbInitInfo_0()
   {
      {
        jinit_DbInitInfo_2((StaticPagesDbInitInfo_jclinit(), StaticPagesDbInitInfo_INITFILE), true);
      }
      return this;
   }
   StaticPagesDbInitInfo jinit_StaticPagesDbInitInfo_1(bool read)
   {
      {
        jinit_DbInitInfo_2((StaticPagesDbInitInfo_jclinit(), StaticPagesDbInitInfo_INITFILE), read);
      }
      return this;
   }
};

JString StaticPagesDbInitInfo_INITFILE;

void StaticPagesDbInitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StaticPagesDbInitInfo_INITFILE = JR_lit("staticpagesbinitdata.dat");
}


