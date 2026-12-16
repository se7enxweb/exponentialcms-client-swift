// Objective-C use of the ExponentialClientObjC product: the children of the top of a site's content tree, one
// item and a search. `swift run ExponentialObjCExample [site]` in Examples/ObjectiveC; in an Xcode project, add the
// product ExponentialClientObjC to the target and import it the same way.

@import Foundation;
@import ExponentialClientObjC;

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        NSString *site = argc > 1 ? @(argv[1]) : @"https://demo.exponential.earth";
        EXPClient *client = [[EXPClient alloc] initWithBaseURL:site];
        client.completionQueue = dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0);
        dispatch_group_t group = dispatch_group_create();

        dispatch_group_enter(group);
        [client fetchChildrenOfLocation:2 limit:10 offset:0 completion:^(EXPContentPage *page, NSError *error) {
            if (error) {
                NSLog(@"children failed: %@ (%ld, %@)", error.localizedDescription, (long)error.code,
                      error.userInfo[EXPClientError.problemCodeKey]);
            } else {
                for (EXPContent *item in page.items) {
                    NSLog(@"%ld %@ (%@)", (long)item.location.locationId, item.name, item.classIdentifier);
                }
                NSLog(@"%lu of %ld", (unsigned long)page.items.count, (long)page.total);
            }
            dispatch_group_leave(group);
        }];

        dispatch_group_enter(group);
        [client fetchLocationWithId:2 completion:^(EXPContent *content, NSError *error) {
            if (content) {
                NSLog(@"%@ at %@: %@", content.name, content.url, content.plainText);
                NSLog(@"title field: %@", [content fieldWithIdentifier:@"title"]);
            } else {
                NSLog(@"location failed: %@", error.localizedDescription);
            }
            dispatch_group_leave(group);
        }];

        dispatch_group_enter(group);
        [client searchWithQuery:@"fitness" parentLocationId:0 limit:5 offset:0
                     completion:^(EXPContentPage *page, NSError *error) {
            NSLog(@"search: %ld hits%@", (long)page.total, error ? error.localizedDescription : @"");
            dispatch_group_leave(group);
        }];

        dispatch_group_wait(group, dispatch_time(DISPATCH_TIME_NOW, 30 * NSEC_PER_SEC));
    }
    return 0;
}
