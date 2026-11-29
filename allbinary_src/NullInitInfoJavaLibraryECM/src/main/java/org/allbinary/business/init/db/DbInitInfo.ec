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
import "DbConnectionInfo"
import "PreLogUtil"

//import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
public class DbInitInfo : DbConnectionInfo
{
public:
   DbInitInfo jinit_DbInitInfo_2(JString initFileName, bool read)
   {
      {
        jinit_DbConnectionInfo_0();
      }
      return this;
   }
   virtual JString getUrl()
   {
        JString url;
        url = DbConnectionInfo::getUrl();
        PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Url: ")), JR_ofString(url)), this, JR_lit("getUrl"));
        return url;
   }
   virtual void write()
   {
   }
   void load()
   {
   }
   virtual void setHasRead(bool value)
   {
   }
};


void DbInitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


