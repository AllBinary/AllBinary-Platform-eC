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
// package org.allbinary.logic.communication.smtp
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class EmailData : JObject
{
public:
   EmailData jinit_EmailData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString EmailData_SERVER;
JString EmailData_NAME;
JString EmailData_FROM;
JString EmailData_TO;
JString EmailData_CC;
JString EmailData_BCC;
JString EmailData_SUBJECT;
JString EmailData_CONTENT;

void EmailData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EmailData_SERVER = JR_lit("EMAIL_SERVER");
   
   EmailData_NAME = JR_lit("EMAIL_NAME");
   
   EmailData_FROM = JR_lit("EMAIL_FROM");
   
   EmailData_TO = JR_lit("EMAIL_TO");
   
   EmailData_CC = JR_lit("EMAIL_CC");
   
   EmailData_BCC = JR_lit("EMAIL_BCC");
   
   EmailData_SUBJECT = JR_lit("EMAIL_SUBJECT");
   
   EmailData_CONTENT = JR_lit("EMAIL_CONTENT");
}


