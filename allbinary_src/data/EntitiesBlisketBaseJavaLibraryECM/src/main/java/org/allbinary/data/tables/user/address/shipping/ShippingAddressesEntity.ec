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
// package org.allbinary.data.tables.user.address.shipping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StreetAddressesEntity"

public class ShippingAddressesEntity : StreetAddressesEntity
{
public:
   JString TABLENAME;

   void jfields_ShippingAddressesEntity()
   {
    this.TABLENAME = JR_lit("shipping");
   }
   ShippingAddressesEntity jinit_ShippingAddressesEntity_1(JString userName)
   {
      {
        jinit_StreetAddressesEntity_1(userName);
        jfields_ShippingAddressesEntity();
        this.setTableName(this.TABLENAME);
      }
      return this;
   }
};


void ShippingAddressesEntity_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


