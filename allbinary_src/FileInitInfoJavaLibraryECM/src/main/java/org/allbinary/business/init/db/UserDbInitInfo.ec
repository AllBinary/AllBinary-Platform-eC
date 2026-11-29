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

public class UserDbInitInfo : DbInitInfo
{
public:
   UserDbInitInfo jinit_UserDbInitInfo_0()
   {
      {
        jinit_DbInitInfo_2((UserDbInitInfo_jclinit(), UserDbInitInfo_INITFILE), true);
      }
      return this;
   }
   UserDbInitInfo jinit_UserDbInitInfo_1(bool read)
   {
      {
        jinit_DbInitInfo_2((UserDbInitInfo_jclinit(), UserDbInitInfo_INITFILE), read);
      }
      return this;
   }
};

JString UserDbInitInfo_INITFILE;

void UserDbInitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UserDbInitInfo_INITFILE = JR_lit("userdbinitdata.dat");
}


