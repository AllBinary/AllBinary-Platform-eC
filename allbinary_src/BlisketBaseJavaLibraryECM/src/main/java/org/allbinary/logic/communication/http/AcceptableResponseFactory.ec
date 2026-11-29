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
// package org.allbinary.logic.communication.http
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AcceptableResponse"

public class AcceptableResponseFactory : JObject
{
public:
   AcceptableResponse HTML;
   AcceptableResponse WML;
   AcceptableResponse VXML;

   void jfields_AcceptableResponseFactory()
   {
    this.HTML = (AcceptableResponse { }).jinit_AcceptableResponse_3(JR_lit("text/html"), JR_lit("html"), 0);
    this.WML = (AcceptableResponse { }).jinit_AcceptableResponse_3(JR_lit("text/wml"), JR_lit("wml"), 1);
    this.VXML = (AcceptableResponse { }).jinit_AcceptableResponse_3(JR_lit("text/vxml"), JR_lit("vxml"), 2);
   }

   AcceptableResponseFactory jinit_AcceptableResponseFactory_0()
   {
      jinit_JObject_0();
      jfields_AcceptableResponseFactory();
      return this;
   }
};

AcceptableResponseFactory AcceptableResponseFactory_instance;

void AcceptableResponseFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AcceptableResponseFactory_instance = (AcceptableResponseFactory { }).jinit_AcceptableResponseFactory_0();
}

AcceptableResponseFactory AcceptableResponseFactory_getInstance()
{
        return (AcceptableResponseFactory_jclinit(), AcceptableResponseFactory_instance);
}


