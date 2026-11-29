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
// package org.allbinary.data.tables.user.address.billing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StreetAddressesEntity"

public class BillingAddressesEntity : StreetAddressesEntity
{
public:
   JString TABLENAME;

   void jfields_BillingAddressesEntity()
   {
    this.TABLENAME = JR_lit("billing");
   }
   BillingAddressesEntity jinit_BillingAddressesEntity_1(JString userName)
   {
      {
        jinit_StreetAddressesEntity_1(userName);
        jfields_BillingAddressesEntity();
        this.setTableName(this.TABLENAME);
      }
      return this;
   }
};


void BillingAddressesEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


