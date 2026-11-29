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
// package org.allbinary.input.automation.module.generic.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "GenericModuleConfigurationInterface"
import "LogUtil"
import "StringUtil"
import "CommonStrings"
import "GenericProfiles"
import "GenericProfile"
import "JDialog"
import "JButton"
import "JLabel"
import "JTextField"
import "ButtonGroup"
import "JTabbedPane"
import "JScrollPane"
import "JList"
import "JRadioButton"
import "JCheckBox"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "GroupLayout"
import "GridLayout"
import "ListSelectionListener"
import "ListSelectionEvent"
import "BorderFactory"
import "Insets"
import "LayoutStyle"
import "GenericProfileDataWorkerType"
import "GenericProfileActionsJPanel"
import "GenericProfileActions"
import "BasicArrayList"

public class GenericModuleConfigurationJPanel : JPanel
{
public:
   LogUtil logUtil;
   StringUtil stringUtil;
   CommonStrings commonStrings;
   GenericProfiles genericProfiles;
   GenericProfile selectedGenericProfile;
   JPanel blankGenericProfileActionsJPanel;
   ButtonGroup buttonGroup2;
   JCheckBox captureComparisonJCheckBox;
   JCheckBox captureMotionAnalysisJCheckBox;
   JButton deleteProfileJButton;
   JTabbedPane genericJTabbedPane;
   JList genericProfilesJList;
   JPanel genericProfilesJPanel;
   JScrollPane genericProfilesJScrollPane;
   JLabel jLabel1;
   JLabel jLabel2;
   JLabel jLabel3;
   JPanel jPanel1;
   JButton newProfileJButton;
   JDialog newProfileJDialog;
   JLabel newProfileNameJLabel;
   JTextField newProfileNameJTextField;
   JButton okNewProfileJButton;
   JRadioButton savedCaptureJRadioButton;
   JRadioButton screenCaptureJRadioButton;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GenericModuleConfigurationInterface") || JPanel::jimplements(jname);
   }

   void jfields_GenericModuleConfigurationJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.stringUtil = StringUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   GenericModuleConfigurationJPanel jinit_GenericModuleConfigurationJPanel_0()
   {
      jinit_JPanel_0();
      jfields_GenericModuleConfigurationJPanel();
      {
        this.initComponents();
        this.setGenericProfiles((GenericProfiles { }).jinit_GenericProfiles_1((GenericProfiles_jclinit(), GenericProfiles_DEFAULT_FILE)));
        this.selectFirstElement();
      }
      return this;
   }
   void initComponents()
   {
        GroupLayout newProfileJDialogLayout;
        GroupLayout jPanel1Layout;
        GroupLayout genericProfilesJPanelLayout;
        GroupLayout blankGenericProfileActionsJPanelLayout;
        this.newProfileJDialog = (JDialog { }).jinit_JDialog_0();
        this.okNewProfileJButton = (JButton { }).jinit_JButton_0();
        this.newProfileNameJLabel = (JLabel { }).jinit_JLabel_0();
        this.newProfileNameJTextField = (JTextField { }).jinit_JTextField_0();
        this.buttonGroup2 = (ButtonGroup { }).jinit_ButtonGroup_0();
        this.genericJTabbedPane = (JTabbedPane { }).jinit_JTabbedPane_0();
        this.genericProfilesJPanel = (JPanel { }).jinit_JPanel_0();
        this.genericProfilesJScrollPane = (JScrollPane { }).jinit_JScrollPane_0();
        this.genericProfilesJList = (JList { }).jinit_JList_0();
        this.newProfileJButton = (JButton { }).jinit_JButton_0();
        this.deleteProfileJButton = (JButton { }).jinit_JButton_0();
        this.jPanel1 = (JPanel { }).jinit_JPanel_0();
        this.screenCaptureJRadioButton = (JRadioButton { }).jinit_JRadioButton_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        this.savedCaptureJRadioButton = (JRadioButton { }).jinit_JRadioButton_0();
        this.captureMotionAnalysisJCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.captureComparisonJCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.jLabel3 = (JLabel { }).jinit_JLabel_0();
        this.blankGenericProfileActionsJPanel = (JPanel { }).jinit_JPanel_0();
        this.newProfileJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(250, 150));
        this.newProfileJDialog.setResizable(false);
        this.okNewProfileJButton.setText(JR_lit("Ok"));
        this.okNewProfileJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.newProfileNameJLabel.setText(JR_lit("New Profile Name"));
        newProfileJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.newProfileJDialog.getContentPane());
        
        this.newProfileJDialog.getContentPane().setLayout(newProfileJDialogLayout);
        
        
        
        
        
        
        
        
        
        
        
        
        newProfileJDialogLayout.setHorizontalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(80, 80, 80).addComponent(this.newProfileNameJLabel)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(30, 30, 30).addComponent(this.newProfileNameJTextField, GroupLayout_PREFERRED_SIZE, 180, GroupLayout_PREFERRED_SIZE)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(100, 100, 100).addComponent(this.okNewProfileJButton))).addContainerGap(35, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        
        
        
        
        newProfileJDialogLayout.setVerticalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(10, 10, 10).addComponent(this.newProfileNameJLabel).addGap(16, 16, 16).addComponent(this.newProfileNameJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addGap(20, 20, 20).addComponent(this.okNewProfileJButton)));
        this.setLayout((GridLayout { }).jinit_GridLayout_2(1, 0));
        this.setMinimumSize((Dimension { }).jinit_Dimension_2(400, 300));
        this.setPreferredSize((Dimension { }).jinit_Dimension_2(700, 700));
        this.genericJTabbedPane.setToolTipText(this.stringUtil.EMPTY_STRING);
        this.genericJTabbedPane.setMinimumSize((Dimension { }).jinit_Dimension_2(800, 600));
        this.genericProfilesJPanel.setMinimumSize((Dimension { }).jinit_Dimension_2(400, 300));
        this.genericProfilesJPanel.setPreferredSize((Dimension { }).jinit_Dimension_2(0, 0));
        this.genericProfilesJList.addListSelectionListener(null /* Java anonymous class of ListSelectionListener: not converted */);
        this.genericProfilesJScrollPane.setViewportView(this.genericProfilesJList);
        this.newProfileJButton.setText(JR_lit("New"));
        this.newProfileJButton.setToolTipText(JR_lit("Creates a new profile"));
        this.newProfileJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.deleteProfileJButton.setText(JR_lit("Delete"));
        this.deleteProfileJButton.setToolTipText(JR_lit("Deletes the selected profile"));
        this.deleteProfileJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jPanel1.setPreferredSize((Dimension { }).jinit_Dimension_2(1000, 100));
        this.screenCaptureJRadioButton.setText(JR_lit("Screen Captures"));
        this.screenCaptureJRadioButton.setToolTipText(JR_lit("Records the screen into memory for logical processing"));
        this.screenCaptureJRadioButton.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.screenCaptureJRadioButton.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.screenCaptureJRadioButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel1.setText(JR_lit("Profile Options"));
        this.jLabel2.setText(JR_lit("Process From:"));
        this.savedCaptureJRadioButton.setText(JR_lit("Saved Images"));
        this.savedCaptureJRadioButton.setToolTipText(JR_lit("Loads images from files for logical processing.  Usually for debugging your profile actions"));
        this.savedCaptureJRadioButton.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.savedCaptureJRadioButton.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.savedCaptureJRadioButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.captureMotionAnalysisJCheckBox.setText(JR_lit("Motion Analysis"));
        this.captureMotionAnalysisJCheckBox.setToolTipText(JR_lit("Uses image comparison and contraints to locate moving objects"));
        this.captureMotionAnalysisJCheckBox.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.captureMotionAnalysisJCheckBox.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.captureMotionAnalysisJCheckBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.captureComparisonJCheckBox.setText(JR_lit("Comparison"));
        this.captureComparisonJCheckBox.setToolTipText(JR_lit("Compares the last two input images for multi image logic"));
        this.captureComparisonJCheckBox.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.captureComparisonJCheckBox.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.captureComparisonJCheckBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel3.setText(JR_lit("Image Processing:"));
        this.jLabel3.setToolTipText(JR_lit("Turns on/off various extended image processing"));
        jPanel1Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        
        
        
        
        
        
        
        
        
        
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.screenCaptureJRadioButton).addComponent(this.jLabel1).addComponent(this.jLabel2).addComponent(this.savedCaptureJRadioButton).addComponent(this.captureMotionAnalysisJCheckBox).addComponent(this.captureComparisonJCheckBox).addComponent(this.jLabel3)).addContainerGap(22, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel2).addGap(7, 7, 7).addComponent(this.screenCaptureJRadioButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.savedCaptureJRadioButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jLabel3).addGap(7, 7, 7).addComponent(this.captureComparisonJCheckBox).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.captureMotionAnalysisJCheckBox).addContainerGap(106, (Short_jclinit(), Short_MAX_VALUE))));
        genericProfilesJPanelLayout = (GroupLayout { }).jinit_GroupLayout_1(this.genericProfilesJPanel);
        this.genericProfilesJPanel.setLayout(genericProfilesJPanelLayout);
        
        
        
        
        
        
        
        
        
        
        
        genericProfilesJPanelLayout.setHorizontalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(this.newProfileJButton).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.deleteProfileJButton)).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(this.genericProfilesJScrollPane, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.jPanel1, GroupLayout_DEFAULT_SIZE, 119, (Short_jclinit(), Short_MAX_VALUE)))).addContainerGap()));
        
        
        
        
        
        
        
        
        genericProfilesJPanelLayout.setVerticalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.newProfileJButton).addComponent(this.deleteProfileJButton)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.jPanel1, GroupLayout_DEFAULT_SIZE, 246, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.genericProfilesJScrollPane, GroupLayout_DEFAULT_SIZE, 246, (Short_jclinit(), Short_MAX_VALUE)))));
        this.genericJTabbedPane.addTab(JR_lit("Profiles"), this.genericProfilesJPanel);
        blankGenericProfileActionsJPanelLayout = (GroupLayout { }).jinit_GroupLayout_1(this.blankGenericProfileActionsJPanel);
        this.blankGenericProfileActionsJPanel.setLayout(blankGenericProfileActionsJPanelLayout);
        
        blankGenericProfileActionsJPanelLayout.setHorizontalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 395, (Short_jclinit(), Short_MAX_VALUE)));
        
        blankGenericProfileActionsJPanelLayout.setVerticalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 275, (Short_jclinit(), Short_MAX_VALUE)));
        this.genericJTabbedPane.addTab(JR_lit("Actions"), this.blankGenericProfileActionsJPanel);
        this.add(this.genericJTabbedPane);
   }
   void savedCaptureJRadioButtonActionPerformed(ActionEvent evt)
   {
      GenericProfile jtemp67;
      GenericProfile jtemp68;
      GenericProfiles jtemp69;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.savedCaptureJRadioButton.isSelected()) {
                this.logUtil.putF(JR_lit("Selected"), this, JR_lit("savedCaptureJRadioButtonActionPerformed"));
                jtemp67 = this.getSelectedGenericProfile();
                jtemp67.add((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_SAVED_CAPTURE));
                jtemp68 = this.getSelectedGenericProfile();
                jtemp68.remove((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_SCREEN_CAPTURE));
                this.screenCaptureJRadioButton.setSelected(false);
                jtemp69 = this.getGenericProfiles();
                jtemp69.save();
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("savedCaptureJRadioButtonActionPerformed"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void screenCaptureJRadioButtonActionPerformed(ActionEvent evt)
   {
      GenericProfile jtemp70;
      GenericProfile jtemp71;
      GenericProfiles jtemp72;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            if (this.screenCaptureJRadioButton.isSelected()) {
                this.logUtil.putF(JR_lit("Selected"), this, JR_lit("screenCaptureJRadioButtonActionPerformed"));
                jtemp70 = this.getSelectedGenericProfile();
                jtemp70.add((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_SCREEN_CAPTURE));
                jtemp71 = this.getSelectedGenericProfile();
                jtemp71.remove((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_SAVED_CAPTURE));
                this.savedCaptureJRadioButton.setSelected(false);
                jtemp72 = this.getGenericProfiles();
                jtemp72.save();
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("screenCaptureJRadioButtonActionPerformed"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void captureMotionAnalysisJCheckBoxActionPerformed(ActionEvent evt)
   {
      GenericProfile jtemp73;
      GenericProfile jtemp74;
      GenericProfiles jtemp75;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            if (this.captureMotionAnalysisJCheckBox.isSelected()) {
                jtemp74 = this.getSelectedGenericProfile();
                jtemp74.add((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_MOTION));
            } else {
                jtemp73 = this.getSelectedGenericProfile();
                jtemp73.remove((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_MOTION));
            }
            jtemp75 = this.getGenericProfiles();
            jtemp75.save();
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("captureComparisonJCheckBoxActionPerformed"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   void captureComparisonJCheckBoxActionPerformed(ActionEvent evt)
   {
      GenericProfile jtemp76;
      GenericProfile jtemp77;
      GenericProfiles jtemp78;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            if (this.captureComparisonJCheckBox.isSelected()) {
                jtemp77 = this.getSelectedGenericProfile();
                jtemp77.add((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_COMPARISON));
            } else {
                jtemp76 = this.getSelectedGenericProfile();
                jtemp76.remove((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_COMPARISON));
            }
            jtemp78 = this.getGenericProfiles();
            jtemp78.save();
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("captureComparisonJCheckBoxActionPerformed"), e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   void updateProfileUI(JString profileNameString)
   {
      JPanel jtemp79;
      GenericProfiles jtemp80;
      GenericProfile jtemp81;
      GenericProfile jtemp82;
      JPanel jtemp83;
        jtemp79 = this.getBlankGenericProfileActionsJPanel();
        jtemp79.removeAll();
        if (profileNameString != null) {
            GenericProfileActionsJPanel genericProfileActionsJPanel;
            GroupLayout layout;
            genericProfileActionsJPanel = (GenericProfileActionsJPanel { }).jinit_GenericProfileActionsJPanel_0();
            jtemp80 = this.getGenericProfiles();
            this.setSelectedGenericProfile(jtemp80.get_(profileNameString));
            jtemp81 = this.getSelectedGenericProfile();
            jtemp81.setGenericProfileActions((GenericProfileActions { }).jinit_GenericProfileActions_2(genericProfileActionsJPanel, profileNameString));
            jtemp82 = this.getSelectedGenericProfile();
            genericProfileActionsJPanel.setGenericProfileActions(jtemp82.getGenericProfileActions());
            genericProfileActionsJPanel.selectFirstElement();
            jtemp83 = this.getBlankGenericProfileActionsJPanel();
            layout = ((GroupLayout)(jtemp83.getLayout()));
            
            
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 395, (Short_jclinit(), Short_MAX_VALUE)).addComponent(genericProfileActionsJPanel, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE));
            
            
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGap(0, 256, (Short_jclinit(), Short_MAX_VALUE)).addComponent(genericProfileActionsJPanel, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE));
            this.updateProfileOptions();
            this.logUtil.putF(JR_lit("Setting Configuration Profile JPanel"), this, JR_lit("updateProfileUI"));
        } else {
            this.logUtil.putF(JR_lit("Null Configuration Profile"), this, JR_lit("updateProfileUI"));
        }
   }
   void selectFirstElement()
   {
      GenericProfiles jtemp89;
        jtemp89 = this.getGenericProfiles();
        
        this.genericProfilesJList.setModel(jtemp89.getDefaultListModelHelper().getListModel());
        
        if (this.genericProfilesJList.getModel().getSize() > 0) {
            
            this.genericProfilesJList.setSelectedValue(this.genericProfilesJList.getModel().getElementAt(0), true);
            
            this.updateProfileUI(((JString)(this.genericProfilesJList.getModel().getElementAt(0))));
        }
   }
   void updateProfileOptions()
   {
      GenericProfile jtemp93;
        GenericProfile genericProfile;
        BasicArrayList vector;
        int size;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("updateProfileOptions"));
        genericProfile = this.getSelectedGenericProfile();
        vector = genericProfile.getGenericProfileDataWorkerTypeVector();
        this.screenCaptureJRadioButton.setSelected(false);
        this.savedCaptureJRadioButton.setSelected(false);
        this.captureComparisonJCheckBox.setSelected(false);
        this.captureMotionAnalysisJCheckBox.setSelected(false);
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            GenericProfileDataWorkerType genericProfileDataWorkerType;
            genericProfileDataWorkerType = ((GenericProfileDataWorkerType)(vector.get_(index)));
            this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(genericProfile.getName()), JR_ofString(JR_lit(" has GenericProfileDataWorkerType: ")))), JR_ofString(genericProfileDataWorkerType.toString())), this, JR_lit("updateProfileOptions"));
            if (genericProfileDataWorkerType == (GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_SCREEN_CAPTURE)) {
                this.logUtil.putF(JR_lit("Screen Capture Selected"), this, JR_lit("updateProfileOptions"));
                this.screenCaptureJRadioButton.setSelected(true);
            } else if (genericProfileDataWorkerType == (GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_SAVED_CAPTURE)) {
                this.logUtil.putF(JR_lit("Saved Capture Selected"), this, JR_lit("updateProfileOptions"));
                this.savedCaptureJRadioButton.setSelected(true);
            } else if (genericProfileDataWorkerType == (GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_COMPARISON)) {
                this.logUtil.putF(JR_lit("Checking Comparison Box"), this, JR_lit("updateProfileOptions"));
                this.captureComparisonJCheckBox.setSelected(true);
            } else if (genericProfileDataWorkerType == (GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_MOTION)) {
                this.logUtil.putF(JR_lit("Checking Motion Box"), this, JR_lit("updateProfileOptions"));
                this.captureMotionAnalysisJCheckBox.setSelected(true);
            }
        } }
        if (!this.screenCaptureJRadioButton.isSelected() && !this.savedCaptureJRadioButton.isSelected()) {
            this.screenCaptureJRadioButton.setSelected(true);
            jtemp93 = this.getSelectedGenericProfile();
            jtemp93.add((GenericProfileDataWorkerType_jclinit(), GenericProfileDataWorkerType_SCREEN_CAPTURE));
        }
        this.logUtil.putF(this.commonStrings.END, this, JR_lit("updateProfileOptions"));
   }
   virtual JPanel getBlankGenericProfileActionsJPanel()
   {
        return this.blankGenericProfileActionsJPanel;
   }
   virtual void setBlankGenericProfileActionsJPanel(JPanel blankGenericProfileActionsJPanel)
   {
        this.blankGenericProfileActionsJPanel = blankGenericProfileActionsJPanel;
   }
   GenericProfiles getGenericProfiles()
   {
        return this.genericProfiles;
   }
   void setGenericProfiles(GenericProfiles genericProfiles)
   {
        this.genericProfiles = genericProfiles;
   }
   virtual GenericProfile getSelectedGenericProfile()
   {
        return this.selectedGenericProfile;
   }
   virtual void setSelectedGenericProfile(GenericProfile selectedGenericProfile)
   {
        this.selectedGenericProfile = selectedGenericProfile;
   }
   void genericProfilesJListValueChanged(ListSelectionEvent evt)
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JString profileNameString;
            profileNameString = ((JString)(this.genericProfilesJList.getSelectedValue()));
            this.updateProfileUI(profileNameString);
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("genericProfilesJListValueChanged"), e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   void deleteProfileJButtonActionPerformed(ActionEvent evt)
   {
      GenericProfiles jtemp94;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JObject * anyType;
            anyType = this.genericProfilesJList.getSelectedValues();
            { int index; for (index = 0; index < JR_len(anyType); index++) {
                JString nextSelectedValueString;
                nextSelectedValueString = ((JString)(anyType[index]));
                jtemp94 = this.getGenericProfiles();
                jtemp94.remove(nextSelectedValueString);
            } }
            this.selectFirstElement();
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("deleteProfileJButtonActionPerformed"), e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   void okNewProfileJButtonActionPerformed(ActionEvent evt)
   {
      GenericProfiles jtemp95;
      GenericProfiles jtemp97;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            JString newProfileName;
            newProfileName = this.newProfileNameJTextField.getText();
            jtemp95 = this.getGenericProfiles();
            jtemp95.add(newProfileName);
            jtemp97 = this.getGenericProfiles();
            
            this.genericProfilesJList.setModel(jtemp97.getDefaultListModelHelper().getListModel());
            this.genericProfilesJList.setSelectedValue(newProfileName, true);
            this.newProfileJDialog.setVisible(false);
            this.updateProfileUI(newProfileName);
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("okNewProfileJButtonActionPerformed"), e);
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   void newProfileJButtonActionPerformed(ActionEvent evt)
   {
        this.newProfileJDialog.setVisible(true);
   }
};


void GenericModuleConfigurationJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


