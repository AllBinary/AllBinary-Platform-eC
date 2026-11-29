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
import "AbeClientInformation"
import "StringMaker"
import "CommonSeps"
import "PartnerIdentifierFileUtil"
import "CommonStrings"
import "ABHashtable"
import "RegistrationConfiguration"

public class MobileClientInformation : AbeClientInformation
{
public:
   MobileClientInformation jinit_MobileClientInformation_4(JString name, JString version, JString specialName, JString shortName)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      CommonSeps jtemp5;
      PartnerIdentifierFileUtil jtemp6;
      {
        JString string;
        JString number;
        CommonStrings commonStrings;
        jtemp5 = CommonSeps_getInstance();
        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = PartnerIdentifierFileUtil_getInstance();
        jtemp3 = jtemp4.append(specialName);
        jtemp2 = jtemp3.append(jtemp5.SPACE);
        jtemp1 = jtemp2.append(jtemp6.get_());
        jinit_AbeClientInformation_4(name, version, jtemp1.toString(), shortName);
        string = this.getSpecialName();
        number = string.substring_1(string.length() - 1);
        if (Integer_getInteger(number) == null) {
            this.setHardSale(false);
        }
        commonStrings = CommonStrings_getInstance();
        if (this.isHardSale()) {
            this.logUtil.putF(JR_lit("Use Hard Coded Selling"), this, commonStrings.CONSTRUCTOR);
        } else {
            this.logUtil.putF(JR_lit("Don't Use Hard Coded Selling"), this, commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual ABHashtable toHashtable()
   {
        ABHashtable hashtable;
        RegistrationConfiguration registrationConfiguration;
        hashtable = AbeClientInformation::toHashtable();
        registrationConfiguration = RegistrationConfiguration_getInstance();
        hashtable.put_2_ObjectObject(registrationConfiguration.NAME, registrationConfiguration.getRegistrationCode());
        return hashtable;
   }
};

JString MobileClientInformation_DESC;
JString MobileClientInformation_ANDROID_DESC;

void MobileClientInformation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MobileClientInformation_DESC = JR_lit("Mobile");
   
   MobileClientInformation_ANDROID_DESC = JR_concat(JR_ofString(JR_lit("Android")), JR_ofString((MobileClientInformation_jclinit(), MobileClientInformation_DESC)));
}


