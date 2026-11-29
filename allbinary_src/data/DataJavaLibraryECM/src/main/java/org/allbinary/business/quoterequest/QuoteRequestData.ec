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
// package org.allbinary.business.quoterequest
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class QuoteRequestData : JObject
{
public:
   JString ID;
   JString PROJECT_INFO;
   JString CUSTOMER_COMMENTS;
   JString BUDGET;
   JString TIMEFRAME;
   JString COMMENTS;

   void jfields_QuoteRequestData()
   {
    this.ID = JR_lit("QUOTEREQUEST_ID");
    this.PROJECT_INFO = JR_lit("QUOTEREQUEST_PROJECT_INFO");
    this.CUSTOMER_COMMENTS = JR_lit("QUOTEREQUEST_CUSTOMER_COMMENTS");
    this.BUDGET = JR_lit("QUOTEREQUEST_BUDGET");
    this.TIMEFRAME = JR_lit("QUOTEREQUEST_TIMEFRAME");
    this.COMMENTS = JR_lit("QUOTEREQUEST_COMMENTS");
   }
   QuoteRequestData jinit_QuoteRequestData_0()
   {
      jinit_JObject_0();
      jfields_QuoteRequestData();
      {
      }
      return this;
   }
};

QuoteRequestData QuoteRequestData_instance;

void QuoteRequestData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   QuoteRequestData_instance = (QuoteRequestData { }).jinit_QuoteRequestData_0();
}

QuoteRequestData QuoteRequestData_getInstance()
{
        return (QuoteRequestData_jclinit(), QuoteRequestData_instance);
}


