// Generated Code Do Not Modify
// package org.allbinary.business.advertisement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameAdStateFactoryInterface"
import "GameAdState"
import "AppNameLicensingAdConfiguration"
import "GameAdStateBase"
import "SoftwareInformation"

public class GameAdStateFactory : JObject
{
public:
   GameAdState * gameAdStateArray;
   GameAdState gameAdState;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameAdStateFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_GameAdStateFactory()
   {
    this.gameAdStateArray = ((GameAdState *) JR_arrayOfRef(1, (GameAdState { }).jinit_GameAdState_1((AppNameLicensingAdConfiguration { }).jinit_AppNameLicensingAdConfiguration_0())));
    this.gameAdState = this.gameAdStateArray[JR_index((void *)(this.gameAdStateArray), 0)];
   }

   GameAdStateFactory jinit_GameAdStateFactory_0()
   {
      jinit_JObject_0();
      jfields_GameAdStateFactory();
      return this;
   }
   virtual GameAdState getCurrentInstance()
   {
        return this.gameAdState;
   }
   virtual GameAdStateBase getInstanceForApp(SoftwareInformation softwareInformation)
   {
        this.gameAdState = this.gameAdStateArray[JR_index((void *)(this.gameAdStateArray), 0)];
        return this.gameAdStateArray[JR_index((void *)(this.gameAdStateArray), 0)];
   }
   virtual bool isEnabled()
   {
        return false;
   }
};

GameAdStateFactory GameAdStateFactory_instance;

void GameAdStateFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameAdStateFactory_instance = (GameAdStateFactory { }).jinit_GameAdStateFactory_0();
}

GameAdStateFactory GameAdStateFactory_getInstance()
{
        return (GameAdStateFactory_jclinit(), GameAdStateFactory_instance);
}


