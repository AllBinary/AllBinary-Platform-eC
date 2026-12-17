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
import "AbeClientInformationInterface"
import "NoOperatingSystem"
import "GenericOperatingSystem"
import "TsUtil"
import "StringUtil"
import "BasicArrayListUtil"
import "BasicArrayList"
import "StringMaker"
import "CommonSeps"
import "AbeClientInformationData"
import "StdUtil"
import "ABHashtable"
import "SystemHardwareFactory"
import "HardwareInterface"

// This is the information sent to the license server
public class ClientInformation : JObject
{
public:
   GenericOperatingSystem operatingSystemInterface;
   TsUtil tsUtil;
   JString name;
   JString shortName;
   JString version;
   JString specialName;
   bool hardSale;
   JString licenseId;
   BasicArrayList licenseServers;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AbeClientInformationInterface") || JObject::jimplements(jname);
   }

   void jfields_ClientInformation()
   {
      StringUtil jtemp1;
      BasicArrayListUtil jtemp2;
    this.operatingSystemInterface = (NoOperatingSystem_jclinit(), NoOperatingSystem_NO_OPERATING_SYSTEM);
    this.tsUtil = TsUtil_getInstance();
    this.hardSale = true;
    jtemp1 = StringUtil_getInstance();
    this.licenseId = jtemp1.EMPTY_STRING;
    jtemp2 = BasicArrayListUtil_getInstance();
    this.licenseServers = jtemp2.getImmutableInstance();
   }
   ClientInformation jinit_ClientInformation_4(JString name, JString version, JString specialName, JString shortName)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      CommonSeps jtemp7;
      jinit_JObject_0();
      jfields_ClientInformation();
      {
        this.name = name;
        this.version = version;
        this.specialName = specialName;
        jtemp7 = CommonSeps_getInstance();
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(shortName);
        jtemp4 = jtemp5.append(jtemp7.UNDERSCORE);
        jtemp3 = jtemp4.append(version);
        this.shortName = jtemp3.toString();
        this.init();
      }
      return this;
   }
   virtual void init()
   {
   }
   virtual GenericOperatingSystem getOperatingSystemInterface()
   {
        return this.operatingSystemInterface;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getSpecialName()
   {
        return this.specialName;
   }
   virtual JString getVersion()
   {
        return this.version;
   }
   virtual JString getLicenseId()
   {
        return this.licenseId;
   }
   virtual BasicArrayList getLicenseServers()
   {
        return this.licenseServers;
   }
   virtual JString getLicenseServer(int index)
   {
        return ((JString)(this.licenseServers.objectArray[JR_index((void *)(this.licenseServers.objectArray), index)]));
   }
   virtual int getNumberOfLicenseServers()
   {
        return this.licenseServers.size();
   }
   virtual ABHashtable toHashtable()
   {
      StdUtil jtemp8;
      SystemHardwareFactory jtemp9;
        AbeClientInformationData abeClientInformationData;
        GenericOperatingSystem genericOperatingSystem;
        ABHashtable clientInfoHashtable;
        JObject hardwareInterface;
        JString hardwareString;
        abeClientInformationData = AbeClientInformationData_getInstance();
        genericOperatingSystem = this.getOperatingSystemInterface();
        jtemp8 = StdUtil_getInstance();
        clientInfoHashtable = jtemp8.createHashtable();
        clientInfoHashtable.put(abeClientInformationData.NAME, this.name);
        clientInfoHashtable.put(abeClientInformationData.VERSION, this.version);
        clientInfoHashtable.put(abeClientInformationData.SPECIALNAME, this.specialName);
        clientInfoHashtable.put(abeClientInformationData.LICENSEID, this.getLicenseId());
        clientInfoHashtable.put(abeClientInformationData.OSNAME, genericOperatingSystem.getName());
        clientInfoHashtable.put(abeClientInformationData.OSARCH, genericOperatingSystem.getArch());
        clientInfoHashtable.put(abeClientInformationData.OSVERSION, genericOperatingSystem.getVersion());
        clientInfoHashtable.put(abeClientInformationData.OS, genericOperatingSystem.toString());
        jtemp9 = SystemHardwareFactory_getInstance();
        hardwareInterface = jtemp9.getInstance1(genericOperatingSystem);
        hardwareString = ((JString)((void * (*)(void *))JR_method(hardwareInterface, "toString"))(hardwareInterface));
        clientInfoHashtable.put(abeClientInformationData.HARDWARE, hardwareString);
        return clientInfoHashtable;
   }
   virtual bool isSameId(JString alicenseId)
   {
        if (this.tsUtil.compareTo(this.getLicenseId(), alicenseId) == 0) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isLargerOrDifferentServerList(BasicArrayList list)
   {
        int size;
        int currentSize;
        size = list.size() - 1;
        currentSize = this.licenseServers.size() - 1;
        if (size > currentSize) {
            return true;
        }
        { int index; for (index = size; index >= 0; index--) {
            JString newServerName;
            newServerName = ((JString)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            { int index2; for (index2 = currentSize; index2 >= 0; index2--) {
                JString nextOldServerName;
                nextOldServerName = ((JString)(this.licenseServers.objectArray[JR_index((void *)(this.licenseServers.objectArray), index)]));
                if (this.tsUtil.compareTo(newServerName, nextOldServerName) != 0) {
                    return true;
                }
            } }
        } }
        return false;
   }
   virtual void setHardSale(bool hardSale)
   {
        this.hardSale = hardSale;
   }
   virtual bool isHardSale()
   {
        return this.hardSale;
   }
   virtual void setOperatingSystemInterface(GenericOperatingSystem operatingSystemInterface)
   {
        this.operatingSystemInterface = operatingSystemInterface;
   }
   virtual void setLicenseId(JString licenseId)
   {
        this.licenseId = licenseId;
   }
   virtual void setLicenseServers(BasicArrayList licenseServers)
   {
        this.licenseServers = licenseServers;
   }
   virtual JString toShortString()
   {
        return this.shortName;
   }
};


void ClientInformation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


