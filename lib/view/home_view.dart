import 'package:ez_medrex/model/credentials/credentials_model.dart';
import 'package:ez_medrex/res/colors/app_colors.dart';
import 'package:ez_medrex/res/widgets/custom_text_field.dart';
import 'package:ez_medrex/utils/app_popups.dart';
import 'package:ez_medrex/utils/no_creds_widget.dart';
import 'package:ez_medrex/view/edit_credentials_view.dart';
import 'package:ez_medrex/view/portal_web_view.dart';
import 'package:ez_medrex/view/profile_view.dart';
import 'package:ez_medrex/viewModels/controller/credentials/credentials_controller.dart';
import 'package:ez_medrex/viewModels/controller/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final CredsController credsController = Get.put(CredsController());

  final UserController userController = Get.find<UserController>();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      credsController.fetchCredentials();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              // 40.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ProfileView(),
                            ));
                      },
                      child: Container(
                        width: 80.w,
                        height: 80.h,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          shape: BoxShape.circle,
                          gradient: AppColors.primaryGradient,
                          border: Border.all(color: AppColors.primaryLittleDark),
                        ),
                        child: Container(
                          height: 100.w,
                          width: 100.h,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            gradient: AppColors.primaryMainGradientLight,
                            border: Border.all(color: AppColors.primaryLittleDark),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              image: userController.getProfileImage(),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Obx(() {
                      return SizedBox(
                        width: 0.7.sw,
                        child: AppInput(
                          placeHolder: "Search by title, portal url, username",
                          horizontalMargin: 0,
                          verticalPadding: 0,
                          controller: credsController.searchController,
                          prefixIcon: Transform.scale(
                            scale: 0.4,
                            child: SvgPicture.asset(
                              "assets/images/search-normal.svg",
                            ),
                          ),
                          postfixIcon: credsController.searchMode.value
                              ? IconButton(
                                  onPressed: () {
                                    credsController.searchMode.value = false;
                                    credsController.searchController.clear();
                                  },
                                  icon: const Icon(Icons.close),
                                )
                              : null,
                          onEnventSumbit: (value) {
                            if (value != "") {
                              credsController.searchCredentials();
                            }
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),
              25.verticalSpace,

              Obx(() {
                return SizedBox(
                  height: 0.7.sh,
                  child: credsController.isLoading.value
                      ? ListView.builder(
                          shrinkWrap: true,
                          itemCount: 4,
                          itemBuilder: (context, index) => const CredentialShimmer(),
                        )
                      : credsController.searchMode.value
                          ? SizedBox(
                              height: 0.75.sh,
                              // color: Colors.red,
                              child: credsController.searchCredsModel.value.data == null
                                  ? NoCredentialsWidget(
                                      onRefresh: () {
                                        // Call your API or reload data
                                      },
                                    )
                                  : ListView.separated(
                                      shrinkWrap: true,
                                      itemCount: credsController.searchCredsModel.value.data!.length,
                                      separatorBuilder: (context, index) => Padding(padding: EdgeInsets.only(bottom: 15.h)),
                                      itemBuilder: (context, index) => CredentialItem(
                                        credsData: credsController.searchCredsModel.value.data![index],
                                        index: index,
                                        credsController: credsController,
                                      ),
                                    ),
                            )
                          : SizedBox(
                              height: 0.75.sh,
                              // color: Colors.red,
                              child: (credsController.credsModel.value.data ?? []).isEmpty
                                  ? NoCredentialsWidget(
                                      onRefresh: () {
                                        // Call your API or reload data
                                      },
                                    )
                                  : ListView.separated(
                                      shrinkWrap: true,
                                      itemCount: credsController.credsModel.value.data!.length,
                                      separatorBuilder: (context, index) => Padding(padding: EdgeInsets.only(bottom: 15.h)),
                                      itemBuilder: (context, index) => CredentialItem(
                                        credsData: credsController.credsModel.value.data![index],
                                        index: index,
                                        credsController: credsController,
                                      ),
                                    ),
                            ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}

class CredentialItem extends StatelessWidget {
  final CredsData credsData;
  final int index;
  final CredsController credsController;

  const CredentialItem({
    super.key,
    required this.credsData,
    required this.index,
    required this.credsController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Slidable(
        key: ValueKey(index),
        startActionPane: ActionPane(
          motion: const ScrollMotion(),
          extentRatio: 0.20,
          children: [
            _buildStartActionButtons(context, credsData),
          ],
        ),
        endActionPane: ActionPane(
          motion: const ScrollMotion(),
          extentRatio: 0.20,
          children: [
            _buildActionButtons(context),
          ],
        ),
        child: _buildCredentialCard(context),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 10.w),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: _buildEditButton(context),
          ),
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: _buildDeleteButton(context),
          ),
        ],
      ),
    );
  }

  Widget _buildStartActionButtons(BuildContext context, CredsData credsData) {
    return Padding(
      padding: EdgeInsets.only(left: 10.w),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: _buildOpenPortalButton(context, credsData),
          ),
        ],
      ),
    );
  }

  Widget _buildOpenPortalButton(BuildContext context, CredsData credsData) {
    return GestureDetector(
      onTap: () {
        if (credsController.isValidUrl(credsData.portalUrl)) {
          Get.to(
            () => PortalWebView(
              url: credsData.portalUrl.toString(),
              username: credsData.userName.toString(),
              password: credsController.showDecryptedPassword(
                credsData.password.toString(),
              ),
            ),
          );
        } else {
          showInfoPopup(
            context: context,
            heading: "Invalid Portal Link",
            title: "Please check the Portal Link and try again.",
            primaryButtonTitle: 'Cancel',
            secondaryButtonTitle: 'Edit Url',
            primaryOnTap: () {
              Get.close(1);
            },
            secondaryOnTap: () {
              Get.off(() => EditCredentialsView(credsData: credsData));
            },
          );
        }
      },
      child: Container(
        width: 45.w,
        height: 45.w, // Ensure square buttons
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: const Icon(
          Icons.open_in_browser_outlined,
          color: AppColors.buttonPrimary,
        ),
      ),
    );
  }

  Widget _buildEditButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => EditCredentialsView(credsData: credsData)),
      child: Container(
        width: 45.w,
        height: 45.w, // Ensure square buttons
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Image.asset("assets/images/edit-2.png"),
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context) {
    return GestureDetector(
      onTap: () => _showDeleteConfirmation(context),
      child: Container(
        width: 45.w,
        height: 45.w,
        decoration: BoxDecoration(
          color: AppColors.editButtonBackgroud,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Image.asset(
          "assets/images/trash.png",
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showPermissionPopup(
      context: context,
      heading: "Delete?",
      title: "Are you sure you want to delete\nthis entry?",
      onClose: () => Get.close(1),
      onSubmit: () => credsController.deleteCredential(credsData.sId!, context),
    );
  }

  Widget _buildCredentialCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.buttonPrimary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle(),
            const SizedBox(
              height: 10,
            ),
            _buildCredentialsRow(context),
            const SizedBox(
              height: 10,
            ),
            _buildLinkRow(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      credsData.title.toString(),
      style: GoogleFonts.lexend(
        fontSize: 24.sp,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildCredentialsRow(context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // Prevents overflow
      children: [
        Expanded(child: _buildUsernameSection(context)),
        15.horizontalSpace,
        Expanded(child: _buildPasswordSection(context)),
      ],
    );
  }

  Widget _buildUsernameSection(context) {
    return Row(
      children: [
        Expanded(
          child: _buildCredentialColumn(
            'User Name',
            credsData.userName.toString(),
          ),
        ),
        5.horizontalSpace,
        _buildCopyButton(credsData.userName.toString(), 'Username', context),
      ],
    );
  }

  Widget _buildPasswordSection(context) {
    return Row(
      children: [
        Expanded(
          child: _buildCredentialColumn('Password', "********"),
        ),
        5.horizontalSpace,
        _buildPasswordCopyButton(context),
      ],
    );
  }

  Widget _buildLinkRow(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: _buildCredentialColumn(
            "Link",
            credsData.portalUrl.toString(),
          ),
        ),
        10.horizontalSpace,
        _buildCopyButton(
          credsData.portalUrl.toString(),
          'Link',
          context,
        ),
      ],
    );
  }

  Widget _buildCredentialColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          value,
          overflow: TextOverflow.ellipsis, // Ensures long text doesn't break layout
          maxLines: 1, // Restricts long text
          style: TextStyle(
            fontSize: 16.sp,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildCopyButton(String text, String type, context) {
    return GestureDetector(
      onTap: () {
        Clipboard.setData(ClipboardData(text: text));
        showCopySuccessPopup(
          context: context,
          heading: '$type Copied',
          title: 'Your $type has been copied\nto the clipboard',
        );
      },
      child: Image.asset("assets/images/copy.png"),
    );
  }

  Widget _buildPasswordCopyButton(context) {
    return GestureDetector(
      onTap: () {
        // Decrypt and copy password
        String password = credsController.showDecryptedPassword(
          credsData.password.toString(),
        );

        // Copy to clipboard
        Clipboard.setData(ClipboardData(
          text: password.toString(),
        ));

        // Show success popup
        showCopySuccessPopup(
          context: context,
          heading: 'Password Copied',
          title: 'Your password has been copied\nto the clipboard',
        );
      },
      child: Image.asset("assets/images/copy.png"),
    );
  }
}

class CredentialShimmer extends StatelessWidget {
  const CredentialShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Shimmer.fromColors(
        baseColor: const Color.fromARGB(255, 219, 219, 219),
        highlightColor: Colors.grey[100]!,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color.fromARGB(255, 219, 219, 219)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTitleShimmer(), // Title Placeholder
                const SizedBox(height: 15),
                _buildCredentialsRow(), // User Name & Password Row
                const SizedBox(height: 10),
                _buildLinkRow(), // Link Row
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// **Title Placeholder**
  Widget _buildTitleShimmer() {
    return Container(
      height: 20,
      width: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  /// **User Name & Password Row**
  Widget _buildCredentialsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCredentialColumn(), // Username Section
        _buildCopyIcon(), // Copy Button for Username
        const SizedBox(width: 10),
        _buildCredentialColumn(), // Password Section
        _buildCopyIcon(), // Copy Button for Password
      ],
    );
  }

  /// **Link Row**
  Widget _buildLinkRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCredentialColumn(), // Link Section
        _buildCopyIcon(), // Copy Button for Link
      ],
    );
  }

  /// **Credential Column for User, Password, and Link**
  Widget _buildCredentialColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 15,
          width: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 5),
        Container(
          height: 12,
          width: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ],
    );
  }

  /// **Copy Button Placeholder**
  Widget _buildCopyIcon() {
    return Container(
      height: 24,
      width: 24,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
