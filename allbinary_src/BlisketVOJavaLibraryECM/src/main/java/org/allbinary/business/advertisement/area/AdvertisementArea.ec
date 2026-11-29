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
// package org.allbinary.business.advertisement.area
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AdvertisementAreaInterface"
import "AdvertisementAreaConstraintsInterface"
import "AdvertisementAreaData"
import "StoreFrontData"
import "DomDocumentHelper"
import "Document"
import "AdvertisementAreaConstraints"
import "AdvertisementCampaignData"
import "HashMap"

public class AdvertisementArea : JObject
{
public:
   JString name;
   JString storeName;
   JString description;
   JObject advertisementAreaConstraintsInterface;
   JString campaign;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AdvertisementAreaInterface") || JObject::jimplements(jname);
   }
   AdvertisementArea jinit_AdvertisementArea_1(HashMap hashMap)
   {
      AdvertisementAreaData jtemp1;
      StoreFrontData jtemp2;
      AdvertisementAreaData jtemp3;
      AdvertisementAreaData jtemp4;
      AdvertisementCampaignData jtemp5;
      jinit_JObject_0();
      {
        JString constraintsDomString;
        Document document;
        jtemp1 = AdvertisementAreaData_getInstance();
        this.name = ((JString)(hashMap.get_(jtemp1.NAME)));
        jtemp2 = StoreFrontData_getInstance();
        this.storeName = ((JString)(hashMap.get_(jtemp2.NAME)));
        jtemp3 = AdvertisementAreaData_getInstance();
        this.description = ((JString)(hashMap.get_(jtemp3.DESCRIPTION)));
        jtemp4 = AdvertisementAreaData_getInstance();
        constraintsDomString = ((JString)(hashMap.get_(jtemp4.CONSTRAINTS)));
        document = DomDocumentHelper_create_1_String(constraintsDomString);
        this.advertisementAreaConstraintsInterface = (AdvertisementAreaConstraints { }).jinit_AdvertisementAreaConstraints_1(document);
        jtemp5 = AdvertisementCampaignData_getInstance();
        this.campaign = ((JString)(hashMap.get_(jtemp5.NAME)));
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getStoreName()
   {
        return this.storeName;
   }
   virtual JString getDescription()
   {
        return this.description;
   }
   virtual JObject getConstraints()
   {
        return this.advertisementAreaConstraintsInterface;
   }
   virtual JString getCampaign()
   {
        return this.campaign;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual void setStoreName(JString storeName)
   {
        this.storeName = storeName;
   }
   virtual void setDescription(JString description)
   {
        this.description = description;
   }
   virtual void setConstraints(JObject advertisementConstraintsInterface)
   {
        this.advertisementAreaConstraintsInterface = this.advertisementAreaConstraintsInterface;
   }
   virtual void setCampaign(JString campaign)
   {
        this.campaign = campaign;
   }
};


void AdvertisementArea_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


