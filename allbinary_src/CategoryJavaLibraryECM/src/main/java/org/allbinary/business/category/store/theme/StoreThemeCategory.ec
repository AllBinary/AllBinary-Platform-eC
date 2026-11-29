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
// package org.allbinary.business.category.store.theme
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Category"
import "StoreThemeCategoryInterface"
import "TransformInfoInterface"
import "BasicArrayList"
import "BasicArrayListD"
import "CategoryPropertiesFactoryInterface"
import "CategoryInterface"
import "Node"
import "DomSearchHelper"
import "ThemesData"
import "NodeList"
import "ThemeData"
import "ThemeValidation"
import "HashMap"

public class StoreThemeCategory : Category
{
public:
   JObject transformInfoInterface;
   BasicArrayList themeVector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "StoreThemeCategoryInterface") || !strcmp(jname, "CategoryInterface") || !strcmp(jname, "TableMappingInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || Category::jimplements(jname);
   }
   StoreThemeCategory jinit_StoreThemeCategory_3(JObject transformInfoInterface, JObject categoryPropertiesFactoryInterface, int level)
   {
      {
        jinit_Category_2(categoryPropertiesFactoryInterface, level);
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   StoreThemeCategory jinit_StoreThemeCategory_4_TransformInfoInterfaceCategoryInterfaceCategoryInterfaceCategoryPropertiesFactoryInterface(JObject transformInfoInterface, JObject rootCategoryInterface, JObject parentCategoryInterface, JObject categoryPropertiesFactoryInterface)
   {
      {
        jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   StoreThemeCategory jinit_StoreThemeCategory_4_TransformInfoInterfaceNodeCategoryPropertiesFactoryInterfaceint(JObject transformInfoInterface, Node node, JObject categoryPropertiesFactoryInterface, int level)
   {
      {
        jinit_Category_2(categoryPropertiesFactoryInterface, level);
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.addThemes(node);
      }
      return this;
   }
   StoreThemeCategory jinit_StoreThemeCategory_5(JObject transformInfoInterface, Node node, JObject rootCategoryInterface, JObject parentCategoryInterface, JObject categoryPropertiesFactoryInterface)
   {
      {
        jinit_Category_3(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        this.transformInfoInterface = transformInfoInterface;
        this.themeVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.addThemes(node);
      }
      return this;
   }
   virtual JObject getTransformInfoInterface()
   {
        return this.transformInfoInterface;
   }
   virtual void addThemes(Node node)
   {
      ThemesData jtemp1;
      ThemeData jtemp3;
        Node themesNode;
        NodeList nodeList;
        jtemp1 = ThemesData_getInstance();
        themesNode = DomSearchHelper_getNode(jtemp1.NAME, node.getChildNodes());
        nodeList = themesNode.getChildNodes();
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node themeNode;
            themeNode = nodeList.item(index);
            jtemp3 = ThemeData_getInstance();
            
            if (themeNode.getNodeName().compareTo(jtemp3.NAME) == 0) {
                this.themeVector.add((ThemeValidation { }).jinit_ThemeValidation_2_StoreThemeCategoryInterfaceNode(this, themeNode));
            }
        } }
   }
   virtual void addTheme(ThemeValidation themeValidation)
   {
        this.themeVector.add(themeValidation);
   }
   virtual BasicArrayList getThemes()
   {
        return this.themeVector;
   }
   virtual Boolean isValid()
   {
        
        if (!Category::isValid().booleanValue()) {
            return false;
        }
        return true;
   }
   virtual HashMap toHashMap()
   {
      ThemesData jtemp5;
        HashMap categoryHashMap;
        categoryHashMap = Category::toHashMap();
        jtemp5 = ThemesData_getInstance();
        categoryHashMap.put(jtemp5.NAME, this.themeVector);
        return categoryHashMap;
   }
   virtual BasicArrayList toVector()
   {
        BasicArrayList categoryVector;
        categoryVector = Category::toVector();
        return categoryVector;
   }
};


void StoreThemeCategory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


