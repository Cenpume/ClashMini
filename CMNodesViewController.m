#import "CMNodesViewController.h"
#import "CMCoreManager.h"

@implementation CMNodesViewController {
    UITableView *_tableView;
    NSArray *_nodes;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"Nodes";
    _nodes = [[NSArray alloc] initWithObjects:@"No nodes configured", nil];
    _tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStylePlain];
    _tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _tableView.dataSource = self;
    _tableView.delegate = self;
    [self.view addSubview:_tableView];
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return [_nodes count];
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *reuse = @"NodeCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:reuse];
    if (!cell) cell = [[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:reuse] autorelease];
    cell.textLabel.text = [_nodes objectAtIndex:indexPath.row];
    cell.detailTextLabel.text = @"Node parser / selection not implemented yet";
    return cell;
}
- (void)dealloc {
    [_tableView release];
    [_nodes release];
    [super dealloc];
}
@end
