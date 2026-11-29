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
// package org.allbinary.logic.system.security.licensing
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbeLicenseInterface"
import "ABHashtable"
import "BasicArrayList"
import "LicenseType"
import "StdUtil"
import "AbeClientInformationData"
import "BasicArrayListD"
import "StringUtil"
import "LicenseTypeFactory"
import "StringValidationUtil"
import "StringMaker"

public class AbeClientLicense : JObject
{
public:
   ABHashtable hashtable;
   JString id;
   BasicArrayList servers;
   JString special;
   LicenseType licenseType;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AbeLicenseInterface") || JObject::jimplements(jname);
   }
   AbeClientLicense jinit_AbeClientLicense_1(ABHashtable hashtable)
   {
      StdUtil jtemp1;
      LicenseTypeFactory jtemp2;
      jinit_JObject_0();
      {
        AbeClientInformationData abeClientInformationData;
        JObject keyValue;
        BasicArrayList vector;
        int size;
        StringUtil stringUtil;
        JString licenseTypeString;
        jtemp1 = StdUtil_getInstance();
        this.hashtable = jtemp1.createHashtable();
        abeClientInformationData = AbeClientInformationData_getInstance();
        keyValue = hashtable.get_(abeClientInformationData.KEY);
        if (keyValue != null) {
            if (JR_isA(keyValue, class(JString))) {
                this.hashtable.put_2_ObjectObject(abeClientInformationData.KEY, keyValue);
            }
        }
        this.id = ((JString)(hashtable.get_(abeClientInformationData.LICENSEID)));
        vector = ((BasicArrayList)(hashtable.get_(abeClientInformationData.LICENSESERVERS)));
        this.servers = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            this.servers.add(vector.get_(index));
        } }
        stringUtil = StringUtil_getInstance();
        this.setSpecial(stringUtil.getNonNull(((JString)(hashtable.get_(abeClientInformationData.SPECIAL)))));
        licenseTypeString = stringUtil.getNonNull(((JString)(hashtable.get_(abeClientInformationData.LICENSE_TYPE))));
        jtemp2 = LicenseTypeFactory_getInstance();
        this.licenseType = jtemp2.getInstance1(licenseTypeString);
      }
      return this;
   }
   virtual bool hasKey()
   {
        return this.isValid();
   }
   virtual JString getKey(JString keyName)
   {
        return ((JString)(this.hashtable.get_(keyName)));
   }
   virtual JString getLicenseId()
   {
        return this.id;
   }
   virtual BasicArrayList getServers()
   {
        return this.servers;
   }
   virtual bool isValid()
   {
      AbeClientInformationData jtemp3;
        StringValidationUtil stringValidationUtil;
        stringValidationUtil = StringValidationUtil_getInstance();
        jtemp3 = AbeClientInformationData_getInstance();
        if (!stringValidationUtil.isEmpty(this.getKey(jtemp3.KEY))) {
            return true;
        }
        return false;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        JString BREAK;
        BasicArrayList serverVector;
        int size;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        BREAK = JR_lit("<br/>");
        stringBuffer.append(JR_lit("License Id: "));
        stringBuffer.append(this.getLicenseId());
        stringBuffer.append(BREAK);
        stringBuffer.append(JR_lit("Is Valid: "));
        stringBuffer.appendboolean(this.isValid());
        stringBuffer.append(BREAK);
        stringBuffer.append(JR_lit("Keys: "));
        stringBuffer.append(this.hashtable.toString());
        stringBuffer.append(BREAK);
        serverVector = this.getServers();
        size = serverVector.size();
        { int index; for (index = 0; index < size; index++) {
            JString nextServerString;
            nextServerString = ((JString)(serverVector.get_(index)));
            stringBuffer.append(JR_lit("Server: "));
            stringBuffer.append(nextServerString);
            stringBuffer.append(BREAK);
        } }
        return stringBuffer.toString();
   }
   void setSpecial(JString special)
   {
        this.special = special;
   }
   virtual JString getSpecial()
   {
        return this.special;
   }
   virtual LicenseType getLicenseType()
   {
        return this.licenseType;
   }
};


void AbeClientLicense_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

bool AbeClientLicense_hasRequiredKeys(ABHashtable resultHashtable)
{
        AbeClientInformationData abeClientInformationData;
        abeClientInformationData = AbeClientInformationData_getInstance();
        if (resultHashtable.containsKey(abeClientInformationData.LICENSEID) && resultHashtable.containsKey(abeClientInformationData.LICENSESERVERS) && resultHashtable.containsKey(abeClientInformationData.KEY) && resultHashtable.containsKey(abeClientInformationData.LICENSE_TYPE)) {
            return true;
        } else {
            return false;
        }
}


