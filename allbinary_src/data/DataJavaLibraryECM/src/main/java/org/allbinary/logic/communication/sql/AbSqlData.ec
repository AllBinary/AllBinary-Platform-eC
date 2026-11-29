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
// package org.allbinary.logic.communication.sql
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AbSqlData : JObject
{
public:
   AbSqlData jinit_AbSqlData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString AbSqlData_ANYSINGLECHARACTERMATCH;
JString AbSqlData_ANYMULTICHARACTERMATCH;
int AbSqlData_MAXNUM = 19;
int AbSqlData_MINSTRING = 1;
int AbSqlData_MAXSTRING = 255;
int AbSqlData_MAXBLOB = 32000;

void AbSqlData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbSqlData_ANYSINGLECHARACTERMATCH = JR_lit("_");
   
   AbSqlData_ANYMULTICHARACTERMATCH = JR_lit("%");
}


