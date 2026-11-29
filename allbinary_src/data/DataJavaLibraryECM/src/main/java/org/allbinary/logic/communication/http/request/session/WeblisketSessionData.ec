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
// package org.allbinary.logic.communication.http.request.session
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class WeblisketSessionData : JObject
{
public:
   WeblisketSessionData jinit_WeblisketSessionData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString WeblisketSessionData_INVALIDATESESSION;
JString WeblisketSessionData_ATTEMPTS;
JString WeblisketSessionData_TIMEOUT;
JString WeblisketSessionData_REMOVABLEUSERNAME;
JString WeblisketSessionData_REMOVABLEPASSWORD;
JString WeblisketSessionData_REMOVABLENEWPASSWORD;
JString WeblisketSessionData_REMOVABLEREENTERNEWPASSWORD;
JString WeblisketSessionData_AUTHENTICATED;

void WeblisketSessionData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WeblisketSessionData_INVALIDATESESSION = JR_lit("SESSION_INVALIDATE_SESSION");
   
   WeblisketSessionData_ATTEMPTS = JR_lit("SESSION_ATTEMPTS");
   
   WeblisketSessionData_TIMEOUT = JR_lit("SESSION_TIMEOUT");
   
   WeblisketSessionData_REMOVABLEUSERNAME = JR_lit("SESSION_REMOVABLE_USER_NAME");
   
   WeblisketSessionData_REMOVABLEPASSWORD = JR_lit("SESSION_REMOVABLE_PASSWORD");
   
   WeblisketSessionData_REMOVABLENEWPASSWORD = JR_lit("SESSION_REMOVABLE_NEW_PASSWORD");
   
   WeblisketSessionData_REMOVABLEREENTERNEWPASSWORD = JR_lit("SESSION_REMOVABLE_REENTER_NEW_PASSWORD");
   
   WeblisketSessionData_AUTHENTICATED = JR_lit("SESSION_AUTHENTICATED");
}


